//
//  JobsMediaGridPicker.swift
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import ImageIO
import PhotosUI
import ObjectiveC
import AVFoundation
import UniformTypeIdentifiers
import JobsPhotoSourceSheet  // 媒体来源选择面板

@MainActor
final class JobsMediaGridPicker: NSObject, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate,
                                 UINavigationControllerDelegate, UIAdaptivePresentationControllerDelegate {
    enum Failure: LocalizedError {
        case unavailableCamera
        case cameraAccessDenied
        case unreadableSelection

        var errorDescription: String? {
            switch self {
            case .unavailableCamera:
                return "这台设备无法打开相机。"
            case .cameraAccessDenied:
                return "请在设置中允许访问相机后重试。"
            case .unreadableSelection:
                return "所选媒体暂时无法读取，请重试。"
            }
        }
    }

    private let completion: (Result<[JobsMediaGridItem], Failure>) -> Void
    private static var lifetimeKey: UInt8 = 0
    private weak var presentedPicker: UIViewController?
    private var work: Task<Void, Never>?
    private var cancelled = false

    init(completion: @escaping (Result<[JobsMediaGridItem], Failure>) -> Void) {
        self.completion = completion
    }

    deinit {
        work?.cancel()
    }

    static func presentSourceSheet(from presenter: UIViewController, identifierPrefix: String,
                                   onAlbum: @escaping () -> Void, onCamera: @escaping () -> Void) {
        JobsPhotoSourceSheet.present(from: presenter,
                                     albumTitle: NSLocalizedString("从手机相册选择", comment: "媒体相册入口"),
                                     cameraTitle: NSLocalizedString("拍摄", comment: "媒体拍摄入口"),
                                     cancelTitle: NSLocalizedString("取消", comment: "关闭媒体来源面板"),
                                     cameraSubtitle: NSLocalizedString("照片或视频", comment: "相机支持的媒体类型"),
                                     accessibilityIdentifierPrefix: identifierPrefix,
                                     onAlbum: onAlbum,
                                     onCamera: onCamera)
    }

    static func show(_ error: Failure, from presenter: UIViewController) {
        let alert = UIAlertController(title: "无法添加媒体", message: error.localizedDescription, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "好", style: .default))
        presenter.present(alert, animated: true)
    }

    func openAlbum(from presenter: UIViewController, limit: Int) {
        var configuration = PHPickerConfiguration()
        configuration.filter = .any(of: [.images,
                                         .videos])
        configuration.selection = .ordered
        configuration.selectionLimit = limit
        configuration.preferredAssetRepresentationMode = .current
        let picker = PHPickerViewController(configuration: configuration)
        picker.delegate = self
        present(picker, from: presenter)
    }

    func openCamera(from presenter: UIViewController) {
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
            completion(.failure(.unavailableCamera))
            return
        }
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            presentCamera(from: presenter)
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { [weak self, weak presenter] granted in
                Task { @MainActor in
                    guard let self, !self.cancelled else {
                        return
                    }
                    if granted, let presenter, presenter.viewIfLoaded?.window != nil,
                       presenter.presentedViewController == nil {
                        self.presentCamera(from: presenter)
                    } else {
                        self.completion(.failure(.cameraAccessDenied))
                    }
                }
            }
        default:
            completion(.failure(.cameraAccessDenied))
        }
    }

    func cancel() {
        cancelled = true
        work?.cancel()
        if let presentedPicker, presentedPicker.presentingViewController != nil, !presentedPicker.isBeingDismissed {
            presentedPicker.dismiss(animated: true)
        }
    }

    func presentationControllerDidDismiss(_ presentationController: UIPresentationController) {
        if !cancelled {
            completion(.success([]))
        }
    }

    private func presentCamera(from presenter: UIViewController) {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        let mediaTypes = (UIImagePickerController.availableMediaTypes(for: .camera) ?? [])
            .filter { identifier in
                guard let type = UTType(identifier) else {
                    return false
                }
                return type.conforms(to: .image) || type.conforms(to: .movie)
            }
        guard !mediaTypes.isEmpty else {
            completion(.failure(.unavailableCamera))
            return
        }
        picker.mediaTypes = mediaTypes
        picker.delegate = self
        picker.modalPresentationStyle = .fullScreen
        present(picker, from: presenter)
    }

    private func present(_ picker: UIViewController, from presenter: UIViewController) {
        // UIKit 的代理是弱引用，选择器销毁前始终保留接收取消事件的代理。
        objc_setAssociatedObject(picker, &Self.lifetimeKey, self, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        presentedPicker = picker
        picker.presentationController?.delegate = self
        presenter.present(picker, animated: true)
    }

    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        picker.dismiss(animated: true) { [weak self] in
            guard let self, !cancelled else {
                return
            }
            guard !results.isEmpty else {
                completion(.success([]))
                return
            }
            work = Task { [weak self] in
                var selected: [JobsMediaGridItem] = []
                for result in results {
                    if Task.isCancelled {
                        return
                    }
                    if let item = await Self.read(result.itemProvider) {
                        selected.append(item)
                    }
                }
                guard let self, !Task.isCancelled else {
                    return
                }
                completion(selected.isEmpty ? .failure(.unreadableSelection) : .success(selected))
            }
        }
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true) { [weak self] in
            guard let self, !cancelled else {
                return
            }
            completion(.success([]))
        }
    }

    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        // 摄像文件在 dismiss 前复制，UIImage 信息由完成回调提供。
        let task = Task.detached(priority: .userInitiated) { [url = info[.mediaURL] as? URL,
                                                             image = info[.originalImage] as? UIImage] () -> JobsMediaGridItem? in
            if let url, let copy = try? JobsMediaGridVideoFile(copying: url) {
                return JobsMediaGridItem(ownedVideo: copy)
            }
            if let data = image?.jpegData(compressionQuality: 0.94) {
                return JobsMediaGridItem(kind: .image(data))
            }
            return JobsMediaGridItem?.none
        }
        work = Task { [weak self, weak picker] in
            let item = await task.value
            picker?.dismiss(animated: true) { [weak self] in
                guard let self, !cancelled else {
                    return
                }
                completion(item.map { .success([$0]) } ?? .failure(.unreadableSelection))
            }
        }
    }

    private static func read(_ provider: NSItemProvider) async -> JobsMediaGridItem? {
        let types = provider.registeredTypeIdentifiers.compactMap(UTType.init)
        if let movie = types.first(where: { $0.conforms(to: .movie) }) {
            return await withCheckedContinuation { continuation in
                provider.loadFileRepresentation(forTypeIdentifier: movie.identifier) { url, _ in
                    guard let url, let file = try? JobsMediaGridVideoFile(copying: url) else {
                        continuation.resume(returning: nil)
                        return
                    }
                    continuation.resume(returning: JobsMediaGridItem(ownedVideo: file))
                }
            }
        }
        let image = types.first(where: { $0 == .gif }) ?? types.first(where: { $0.conforms(to: .image) })
        guard let image else {
            return nil
        }
        return await withCheckedContinuation { continuation in
            provider.loadDataRepresentation(forTypeIdentifier: image.identifier) { data, _ in
                guard let data, let source = CGImageSourceCreateWithData(data as CFData, nil),
                      CGImageSourceGetCount(source) > 0 else {
                    continuation.resume(returning: nil)
                    return
                }
                let kind: JobsMediaGridItem.Kind = CGImageSourceGetCount(source) > 1
                    ? .animatedImage(data)
                    : .image(data)
                continuation.resume(returning: JobsMediaGridItem(kind: kind))
            }
        }
    }
}
