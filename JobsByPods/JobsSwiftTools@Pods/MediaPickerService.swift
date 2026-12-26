//
//  MediaPickerService.swift
//  JobsSwiftTools
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import Photos
import ImageIO
import PhotosUI
import ObjectiveC
import AVFoundation
#if canImport(UniformTypeIdentifiers)
import UniformTypeIdentifiers

// UniformTypeIdentifiers：iOS 14+
#endif
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsByPhotosUI        // 相册选择封装
import JobsSwiftBaseDefines  // 基础常量与系统工具

public enum MediaPickerError: Error {

    case noPresenter
    case permissionDenied
    case unavailable
    case presenterBusy
    case timedOut
    case cancelled
    case decodingFailed
    case decodedMemoryBudgetExceeded
}

public enum PickedLibraryMedia {
    case image(UIImage)
    /// 文件位于调用方提供的目录。由调用方在不再使用时移除。
    case video(URL)
}

@MainActor
public final class MediaPickerService: NSObject {

    // ---------- 一键：相机 ----------
    public static func pickFromCamera(from presenter: UIViewController,
                                      allowsEditing: Bool = false,
                                      onFailure: ((MediaPickerError) -> Void)? = nil,
                                      onImage: @escaping (UIImage) -> Void) {
        PermissionCenter.ensure(.camera,
                                from: presenter,
                                onDenied: {
            onFailure?(.permissionDenied)
        }) {
            guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
                onMainAsync {
                    "此设备不支持相机".toast
                    onFailure?(.unavailable)
                }
                return
            }
            onMainAsync {
                guard canPresent(from: presenter) else {
                    onFailure?(.presenterBusy)
                    return
                }
                let proxy = CameraProxy(allowsEditing: allowsEditing,
                                        jobsByVoidBlock: onImage)
                proxy.onFailure = onFailure
                attachProxy(proxy,
                            to: presenter)
                presenter.present(UIImagePickerController
                    .jobsMake { _ in }
                    .bySourceType(.camera)
                    .byAllowsEditing(allowsEditing)
                    .byDelegate(proxy),
                                  animated: true)
            }
        }
    }
    // ---------- 一键：系统相册（多选，默认 9） ----------
    public static func pickFromPhotoLibrary(from presenter: UIViewController,
                                            maxSelection: Int = 9,
                                            imagesOnly: Bool = true,
                                            loadTimeout: TimeInterval = 30,
                                            thumbnailMaxPixelSize: Int? = nil,
                                            onFailure: ((MediaPickerError) -> Void)? = nil,
                                            onImages: @escaping ([UIImage]) -> Void) {
        let presentPicker = {
            onMainAsync {
                guard canPresent(from: presenter) else {
                    onFailure?(.presenterBusy)
                    return
                }
                if #available(iOS 14, *) {
                    let config = PHPickerConfiguration(photoLibrary: .shared())
                        .bySelectionLimit(maxSelection)
                        .byFilter(imagesOnly ? .images : .any(of: [.images,
                                                                   .livePhotos,
                                                                   .videos]))
                    let proxy = PHPickerProxy(timeout: loadTimeout,
                                              thumbnailMaxPixelSize: thumbnailMaxPixelSize,
                                              jobsByVoidBlock: onImages)
                    proxy.onFailure = onFailure
                    attachProxy(proxy,
                                to: presenter)
                    presenter.present(PHPickerViewController(configuration: config)
                        .byDelegate(proxy),
                                      animated: true)
                } else {
                    guard UIImagePickerController.isSourceTypeAvailable(.photoLibrary) else {
                        onFailure?(.unavailable)
                        return
                    }
                    let proxy = LegacyLibraryProxy { img in
                        onImages(img.map {
                            [$0]
                        } ?? [])
                    }
                    proxy.onFailure = onFailure
                    attachProxy(proxy,
                                to: presenter)
                    presenter.present(UIImagePickerController
                        .jobsMake { _ in }
                        .bySourceType(.photoLibrary)
                        .byAllowsEditing(false)
                        .byDelegate(proxy),
                                      animated: true)
                }
            }
        }
        if #available(iOS 14, *) {
            presentPicker()
        } else {
            PermissionCenter.ensure(.photoLibraryReadWrite,
                                    from: presenter,
                                    onDenied: {
                onFailure?(.permissionDenied)
            },
                                    onAuthorized: presentPicker)
        }
    }
    @available(iOS 14.0, *)
    public static func pickPhotoOrVideo(from presenter: UIViewController,
                                        copyingVideosTo directory: URL,
                                        onFailure: ((MediaPickerError) -> Void)? = nil,
                                        onMedia: @escaping (PickedLibraryMedia) -> Void) {
        guard canPresent(from: presenter) else {
            onFailure?(.presenterBusy)
            return
        }
        var configuration = PHPickerConfiguration(photoLibrary: PHPhotoLibrary.shared())
        configuration.selectionLimit = 1
        configuration.filter = .any(of: [.images,
                                         .videos])
        configuration.preferredAssetRepresentationMode = .current
        let proxy = PhotoOrVideoPickerProxy(directory: directory, onFailure: onFailure, onMedia: onMedia)
        let picker = PHPickerViewController(configuration: configuration)
        attachProxy(proxy, to: presenter)
        picker.delegate = proxy
        presenter.present(picker, animated: true)
    }

    // ---------- 一键：录制视频 ----------
    public static func recordVideo(from presenter: UIViewController,
                                   maxDuration: TimeInterval = 30,
                                   quality: UIImagePickerController.QualityType = .typeHigh,
                                   onFailure: ((MediaPickerError) -> Void)? = nil,
                                   onVideoURL: @escaping (URL) -> Void) {
        // 依次确认相机 + 麦克风
        PermissionCenter.ensure(.camera,
                                from: presenter,
                                onDenied: {
            onFailure?(.permissionDenied)
        }) {
            PermissionCenter.ensure(.microphone,
                                    from: presenter,
                                    onDenied: {
                onFailure?(.permissionDenied)
            }) {
                guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
                    "此设备不支持相机".toast
                    onFailure?(.unavailable)
                    return
                }
                // 1) 能力检查：是否支持录视频 UTI
                let movieUTI: String = {
                    if #available(iOS 14.0, *) {
                        return UTType.movie.identifier
                    } // "public.movie"
                    else {
                        return "public.movie"
                    }
                }()
                let supported = UIImagePickerController.availableMediaTypes(for: .camera) ?? []
                guard supported.contains(movieUTI) else {
                    "此设备不支持视频录制".toast
                    onFailure?(.unavailable)
                    return
                }
                // 2) 能力检查：哪个摄像头支持 video
                let chooseDevice: UIImagePickerController.CameraDevice? = {
                    @MainActor func supportsVideo(_ device: UIImagePickerController.CameraDevice) -> Bool {
                        guard UIImagePickerController.isCameraDeviceAvailable(device),
                              let modes = UIImagePickerController.availableCaptureModes(for: device) else {
                            return false
                        }
                        // modes: [NSNumber]，对比 CameraCaptureMode.video 的 rawValue
                        return modes.contains {
                            $0.intValue == UIImagePickerController.CameraCaptureMode.video.rawValue
                        }
                    // 或者：
                    // return modes.compactMap { UIImagePickerController.CameraCaptureMode(rawValue: $0.intValue) }
                    //            .contains(.video)
                    }
                    if supportsVideo(.rear)  {
                        return .rear
                    }
                    if supportsVideo(.front) {
                        return .front
                    }
                    return nil
                }()
                guard let device = chooseDevice else {
                    onMainAsync {
                        "未检测到可用摄像头用于录制".toast
                        onFailure?(.unavailable)
                    }
                    return
                }
                // 3) 顺序很重要：先 mediaTypes，后 cameraCaptureMode
                onMainAsync {
                    guard canPresent(from: presenter) else {
                        onFailure?(.presenterBusy)
                        return
                    }
                    let proxy = VideoCameraProxy { url in
                        onVideoURL(url)
                    }
                    proxy.onFailure = onFailure
                    let picker = UIImagePickerController
                        .jobsMake { _ in }
                        .bySourceType(.camera)
                        .byCameraDevice(device)
                        .byVideoQuality(quality)
                        .byVideoMaximumDuration(maxDuration.isFinite && maxDuration > 0 ? min(maxDuration,
                                                                                              3_600) : 30)
                        .byDelegate(proxy)
                    if #available(iOS 14.0, *) {
                        picker.byMediaTypes([UTType.movie.identifier]) // ✅ 先设类型
                    } else {
                        picker.byMediaTypes(["public.movie"])
                    }
                    picker.byCameraCaptureMode(.video)
                    attachProxy(proxy,
                                to: presenter)
                    presenter.present(picker,
                                      animated: true)
                }
            }
        }
    }
}
// ================================== 代理们 ==================================
// 相机拍照
private final class CameraProxy: NSObject,
                                 UIImagePickerControllerDelegate,
                                 UINavigationControllerDelegate,
                                 MediaSessionProxy {

    var isFinished = false
    weak var host: UIViewController?
    var onFailure: ((MediaPickerError) -> Void)?
    let allowsEditing: Bool
    let jobsByVoidBlock: (UIImage) -> Void

    init(allowsEditing: Bool,
         jobsByVoidBlock: @escaping (UIImage) -> Void) {
        self.allowsEditing = allowsEditing
        self.jobsByVoidBlock = jobsByVoidBlock
    }

    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        let key: UIImagePickerController.InfoKey = allowsEditing ? .editedImage : .originalImage
        guard finishProxy(self) else {
            return
        }
        if let img = info[key] as? UIImage {
            jobsByVoidBlock(img)
        } else {
            onFailure?(.decodingFailed)
        }
        picker.dismiss(animated: true)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        guard finishProxy(self) else {
            return
        }
        picker.dismiss(animated: true)
        onFailure?(.cancelled)
    }
}
@available(iOS 14.0, *)
@MainActor
private final class PhotoOrVideoPickerProxy: NSObject, PHPickerViewControllerDelegate, MediaSessionProxy {
    weak var host: UIViewController?
    var isFinished = false
    private var selectionReceived = false
    private var progress: Progress?
    private var timeout: DispatchWorkItem?
    private let directory: URL
    private let onFailure: ((MediaPickerError) -> Void)?
    private let onMedia: (PickedLibraryMedia) -> Void

    init(directory: URL, onFailure: ((MediaPickerError) -> Void)?, onMedia: @escaping (PickedLibraryMedia) -> Void) {
        self.directory = directory
        self.onFailure = onFailure
        self.onMedia = onMedia
    }

    deinit {
        progress?.cancel()
        timeout?.cancel()
    }

    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        guard !selectionReceived else {
            return
        }
        selectionReceived = true
        let provider = results.first?.itemProvider
        picker.dismiss(animated: true) { [weak self] in
            guard let self else {
                return
            }
            guard let provider else {
                self.finish(.failure(.cancelled))
                return
            }
            self.load(provider)
        }
    }

    private func load(_ provider: NSItemProvider) {
        let timeout = DispatchWorkItem { [weak self] in
            self?.finish(.failure(.timedOut))
        }
        self.timeout = timeout
        DispatchQueue.main.asyncAfter(deadline: .now() + 60, execute: timeout)
        if let type = provider.registeredTypeIdentifiers.first(where: { UTType($0)?.conforms(to: .movie) == true }) {
            let directory = self.directory
            progress = provider.loadFileRepresentation(forTypeIdentifier: type) { [weak self] source, _ in
                let local = source.flatMap { source -> URL? in
                    let fallbackExtension = UTType(type)?.preferredFilenameExtension ?? "mov"
                    let ext = source.pathExtension.isEmpty ? fallbackExtension : source.pathExtension
                    let destination = directory.appendingPathComponent(UUID().uuidString).appendingPathExtension(ext)
                    do {
                        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
                        try FileManager.default.copyItem(at: source, to: destination)
                        return destination
                    } catch {
                        return nil
                    }
                }
                DispatchQueue.main.async {
                    guard let self, !self.isFinished else {
                        if let local {
                            try? FileManager.default.removeItem(at: local)
                        }
                        return
                    }
                    self.finish(local.map { .success(.video($0)) } ?? .failure(.decodingFailed))
                }
            }
        } else {
            progress = provider.loadObject(ofClass: UIImage.self) { [weak self] image, _ in
                DispatchQueue.main.async {
                    self?.finish((image as? UIImage).map { .success(.image($0)) } ?? .failure(.decodingFailed))
                }
            }
        }
    }

    private func finish(_ result: Result<PickedLibraryMedia, MediaPickerError>) {
        guard finishProxy(self) else {
            return
        }
        timeout?.cancel()
        timeout = nil
        progress?.cancel()
        progress = nil
        switch result {
        case .success(let media):
            onMedia(media)
        case .failure(let error):
            onFailure?(error)
        }
    }
}
// iOS 14+ 相册多选
@available(iOS 14, *)
private final class PHPickerProxy: NSObject,
                                   PHPickerViewControllerDelegate,
                                   MediaSessionProxy {

    var isFinished = false
    weak var host: UIViewController?
    var onFailure: ((MediaPickerError) -> Void)?
    private var selectionReceived = false
    private var decodedImages: [UIImage] = []
    private var decodedBytes = 0
    private var progress: Progress?
    private var timeoutWork: DispatchWorkItem?
    private let timeout: TimeInterval
    private let thumbnailMaxPixelSize: Int?
    let jobsByVoidBlock: ([UIImage]) -> Void

    init(timeout: TimeInterval,
         thumbnailMaxPixelSize: Int?,
         jobsByVoidBlock: @escaping ([UIImage]) -> Void) {
        self.timeout = timeout.isFinite && timeout > 0 ? min(timeout,
                                                             300) : 30
        self.thumbnailMaxPixelSize = thumbnailMaxPixelSize.map { min(max($0, 1), 4_096) }
        self.jobsByVoidBlock = jobsByVoidBlock
    }

    deinit {
        progress?.cancel()
        timeoutWork?.cancel()
    }

    func picker(_ picker: PHPickerViewController,
                didFinishPicking results: [PHPickerResult]) {
        guard !selectionReceived, !isFinished else {
            return
        }
        selectionReceived = true
        picker.dismiss(animated: true)
        guard !results.isEmpty else {
            guard finishProxy(self) else {
                return
            }
            jobsByVoidBlock([])
            return
        }
        let work = DispatchWorkItem { [weak self] in
            self?.fail(.timedOut)
        }
        timeoutWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + timeout,
                                      execute: work)
        loadNext(results,
                 index: 0)
    }

    private func fail(_ error: MediaPickerError) {
        guard finishProxy(self) else {
            return
        }
        progress?.cancel()
        progress = nil
        timeoutWork?.cancel()
        timeoutWork = nil
        decodedImages.removeAll()
        onFailure?(error)
    }

    private func loadNext(_ results: [PHPickerResult],
                          index: Int) {
        guard !isFinished else {
            return
        }
        guard index < results.count else {
            guard finishProxy(self) else {
                return
            }
            timeoutWork?.cancel()
            timeoutWork = nil
            progress = nil
            let images = decodedImages
            decodedImages.removeAll()
            jobsByVoidBlock(images)
            return
        }
        let provider = results[index].itemProvider
        if let thumbnailMaxPixelSize,
           let identifier = provider.registeredTypeIdentifiers.first(where: {
               UTType($0)?.conforms(to: .image) == true
           }) {
            progress = provider.loadFileRepresentation(forTypeIdentifier: identifier) { [weak self] url, _ in
                let image = url.flatMap { Self.thumbnail(at: $0, maxPixelSize: thumbnailMaxPixelSize) }
                onMainAsync {
                    guard let self, !self.isFinished else {
                        return
                    }
                    if let image {
                        self.appendImage(image, results: results, index: index)
                    } else {
                        self.loadImageObject(provider, results: results, index: index)
                    }
                }
            }
            return
        }
        loadImageObject(provider, results: results, index: index)
    }

    private func loadImageObject(_ provider: NSItemProvider,
                                 results: [PHPickerResult],
                                 index: Int) {
        guard provider.canLoadObject(ofClass: UIImage.self) else {
            fail(.decodingFailed)
            return
        }
        progress = provider.loadObject(ofClass: UIImage.self) { [weak self] object, error in
            onMainAsync {
                guard let self, !self.isFinished else {
                    return
                }
                guard let image = object as? UIImage, error == nil else {
                    self.fail(.decodingFailed)
                    return
                }
                self.appendImage(image, results: results, index: index)
            }
        }
    }

    private func appendImage(_ image: UIImage, results: [PHPickerResult], index: Int) {
        let cost = image.cgImage.map {
            $0.bytesPerRow.multipliedReportingOverflow(by: $0.height)
        }
        guard let cost, !cost.overflow,
              cost.partialValue <= 64 * 1024 * 1024 - decodedBytes else {
            fail(.decodedMemoryBudgetExceeded)
            return
        }
        decodedBytes += cost.partialValue
        decodedImages.append(image)
        loadNext(results, index: index + 1)
    }

    private nonisolated static func thumbnail(at url: URL, maxPixelSize: Int) -> UIImage? {
        let sourceOptions = [kCGImageSourceShouldCache: false] as CFDictionary
        guard let source = CGImageSourceCreateWithURL(url as CFURL, sourceOptions) else {
            return nil
        }
        let thumbnailOptions = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: maxPixelSize
        ] as CFDictionary
        guard let image = CGImageSourceCreateThumbnailAtIndex(source, 0, thumbnailOptions) else {
            return nil
        }
        return UIImage(cgImage: image)
    }
}
// 老系统相册（单选）
private final class LegacyLibraryProxy: NSObject,
                                        UIImagePickerControllerDelegate,
                                        UINavigationControllerDelegate,
                                        MediaSessionProxy {

    var isFinished = false
    weak var host: UIViewController?
    var onFailure: ((MediaPickerError) -> Void)?
    let jobsByVoidBlock: (UIImage?) -> Void

    init(jobsByVoidBlock: @escaping (UIImage?) -> Void) {
        self.jobsByVoidBlock = jobsByVoidBlock
    }

    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard finishProxy(self) else {
            return
        }
        let img = info[.originalImage] as? UIImage
        if img == nil {
            onFailure?(.decodingFailed)
        }
        jobsByVoidBlock(img)
        picker.dismiss(animated: true)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        guard finishProxy(self) else {
            return
        }
        picker.dismiss(animated: true)
        onFailure?(.cancelled)
        jobsByVoidBlock(nil)
    }
}
// 录像
private final class VideoCameraProxy: NSObject,
                                      UIImagePickerControllerDelegate,
                                      UINavigationControllerDelegate,
                                      MediaSessionProxy {

    var isFinished = false
    weak var host: UIViewController?
    var onFailure: ((MediaPickerError) -> Void)?
    let jobsByVoidBlock: (URL) -> Void
    init(jobsByVoidBlock: @escaping (URL) -> Void) {
        self.jobsByVoidBlock = jobsByVoidBlock
    }

    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard finishProxy(self) else {
            return
        }
        if let url = info[.mediaURL] as? URL {
            jobsByVoidBlock(url)
        } else {
            onFailure?(.decodingFailed)
        }
        picker.dismiss(animated: true)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        guard finishProxy(self) else {
            return
        }
        picker.dismiss(animated: true)
        onFailure?(.cancelled)
    }
}
// ================================== AO：把代理挂到 VC 防止释放 ==================================
@MainActor
private protocol MediaSessionProxy: AnyObject {

    var host: UIViewController? { get set }
    var isFinished: Bool { get set }
}

@MainActor
private func canPresent(from host: UIViewController) -> Bool {
    host.viewIfLoaded?.window != nil && host.presentedViewController == nil &&
        objc_getAssociatedObject(host,
                                 &mediaPickerProxy) == nil
}

@MainActor
@discardableResult
private func finishProxy(_ proxy: MediaSessionProxy) -> Bool {
    guard !proxy.isFinished else {
        return false
    }
    proxy.isFinished = true
    releaseProxy(proxy)
    return true
}

@MainActor
private func releaseProxy(_ proxy: MediaSessionProxy) {
    guard let host = proxy.host,
          objc_getAssociatedObject(host,
                                   &mediaPickerProxy) as AnyObject? === proxy else {
        return
    }
    objc_setAssociatedObject(host,
                             &mediaPickerProxy,
                             nil,
                             .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    proxy.host = nil
}

private var mediaPickerProxy = UInt8(0)
@MainActor
private func attachProxy(_ proxy: AnyObject,
                         to host: UIViewController) {
    (proxy as? MediaSessionProxy)?.host = host
    objc_setAssociatedObject(host,
                             &mediaPickerProxy,
                             proxy,
                             .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
}
// ================================== VC 便利方法 ==================================
public extension NSObject {

    /// 一键：相机拍照
    @MainActor
    func pickFromCamera(allowsEditing: Bool = false,
                        onFailure: ((MediaPickerError) -> Void)? = nil,
                        onImage: @escaping (UIImage) -> Void) {
        guard let presenter = UIApplication.jobsTopMostVC() else {
            onFailure?(.noPresenter)
            return
        }
        MediaPickerService.pickFromCamera(from: presenter,
                                          allowsEditing: allowsEditing,
                                          onFailure: onFailure,
                                          onImage: onImage)
    }
    /// 一键：相册选图（默认最多 9 张；传 0 表示不限制）
    @MainActor
    func pickFromPhotoLibrary(maxSelection: Int = 9,
                              imagesOnly: Bool = true,
                              loadTimeout: TimeInterval = 30,
                              onFailure: ((MediaPickerError) -> Void)? = nil,
                              onImages: @escaping ([UIImage]) -> Void) {
        guard let presenter = UIApplication.jobsTopMostVC() else {
            onFailure?(.noPresenter)
            onImages([])
            return
        }
        MediaPickerService.pickFromPhotoLibrary(from: presenter,
                                                maxSelection: maxSelection,
                                                imagesOnly: imagesOnly,
                                                loadTimeout: loadTimeout,
                                                onFailure: onFailure,
                                                onImages: onImages)
    }
    /// 一键：录制视频
    @MainActor
    func recordVideo(maxDuration: TimeInterval = 30,
                     quality: UIImagePickerController.QualityType = .typeHigh,
                     onFailure: ((MediaPickerError) -> Void)? = nil,
                     onVideoURL: @escaping (URL) -> Void) {
        guard let presenter = UIApplication.jobsTopMostVC() else {
            onFailure?(.noPresenter)
            return
        }
        MediaPickerService.recordVideo(from: presenter,
                                       maxDuration: maxDuration,
                                       quality: quality,
                                       onFailure: onFailure,
                                       onVideoURL: onVideoURL)
    }
}
