//
//  JobsAsyncUIKitImageLoader.swift
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

import ImageIO
import Foundation

public enum JobsAsyncUIKitImageLoadError: Error, Equatable, Sendable {
    case unsupportedURL
    case invalidResponse
    case httpStatus(Int)
    case exceedsByteLimit
    case invalidImage
    case transport(Int)
}

public enum JobsAsyncUIKitImageLoadEvent: Sendable {
    case progress(Double)
    case finished(Result<Data, JobsAsyncUIKitImageLoadError>)
}

@MainActor
public final class JobsAsyncUIKitImageLoad {
    public private(set) var isCancelled = false
    fileprivate var cancellation: (() -> Void)?

    fileprivate init() {}

    public func cancel() {
        guard let cancellation else {
            return
        }
        self.cancellation = nil
        isCancelled = true
        cancellation()
    }
}

/// 合并相同 URL 的进行中下载。缓存为短期内存缓存，回调始终在主线程。
@MainActor
public final class JobsAsyncUIKitImageLoader {
    public static let shared = JobsAsyncUIKitImageLoader()
    public typealias Handler = @MainActor (JobsAsyncUIKitImageLoadEvent) -> Void

    private struct Subscriber {
        let load: JobsAsyncUIKitImageLoad
        let handler: Handler
    }

    private final class Flight {
        let id = UUID()
        let task: URLSessionDataTask
        var subscribers: [UUID: Subscriber] = [:]

        init(task: URLSessionDataTask) {
            self.task = task
        }
    }

    private final class CachedImage {
        let data: Data
        let expiresAt: TimeInterval

        init(data: Data) {
            self.data = data
            expiresAt = ProcessInfo.processInfo.systemUptime + 120
        }
    }

    private let session: URLSession
    private let delegate: ImageDownloadDelegate
    private let cache = NSCache<NSURL, CachedImage>()
    private var inflight: [URL: Flight] = [:]

    public init(configuration: URLSessionConfiguration = .ephemeral,
                maximumResponseBytes: Int = 12 * 1_024 * 1_024,
                memoryCacheBytes: Int = 16 * 1_024 * 1_024) {
        let delegate = ImageDownloadDelegate(byteLimit: max(1, maximumResponseBytes))
        self.delegate = delegate
        session = URLSession(configuration: configuration, delegate: delegate, delegateQueue: delegate.queue)
        cache.totalCostLimit = max(0, memoryCacheBytes)
        cache.countLimit = 96
    }

    deinit {
        session.invalidateAndCancel()
    }

    @discardableResult
    public func load(_ url: URL, handler: @escaping Handler) -> JobsAsyncUIKitImageLoad {
        let load = JobsAsyncUIKitImageLoad()
        guard let scheme = url.scheme?.lowercased(), ["https",
                                                      "http"].contains(scheme), url.host != nil else {
            enqueue(.failure(.unsupportedURL), for: load, handler: handler)
            return load
        }

        if let cached = cache.object(forKey: url as NSURL) {
            if cached.expiresAt > ProcessInfo.processInfo.systemUptime {
                enqueue(.success(cached.data), for: load, handler: handler)
                return load
            }
            cache.removeObject(forKey: url as NSURL)
        }

        let subscriberID = UUID()
        let subscriber = Subscriber(load: load, handler: handler)
        let flight: Flight
        if let existing = inflight[url] {
            flight = existing
            flight.subscribers[subscriberID] = subscriber
        } else {
            let task = session.dataTask(with: url)
            flight = Flight(task: task)
            flight.subscribers[subscriberID] = subscriber
            inflight[url] = flight
            let flightID = flight.id
            delegate.start(task) { [weak self] event in
                DispatchQueue.main.async { [weak self] in
                    self?.receive(event, url: url, flightID: flightID)
                }
            }
        }
        let flightID = flight.id
        load.cancellation = { [weak self] in
            guard let self, let current = self.inflight[url], current.id == flightID else {
                return
            }
            current.subscribers.removeValue(forKey: subscriberID)
            if current.subscribers.isEmpty {
                self.inflight.removeValue(forKey: url)
                current.task.cancel()
            }
        }
        return load
    }

    public func removeAllCachedImages() {
        cache.removeAllObjects()
    }

    private func enqueue(_ result: Result<Data, JobsAsyncUIKitImageLoadError>,
                         for load: JobsAsyncUIKitImageLoad, handler: @escaping Handler) {
        load.cancellation = {}
        DispatchQueue.main.async {
            guard !load.isCancelled else {
                return
            }
            load.cancellation = nil
            handler(.finished(result))
        }
    }

    private func receive(_ event: JobsAsyncUIKitImageLoadEvent, url: URL, flightID: UUID) {
        guard let flight = inflight[url], flight.id == flightID else {
            return
        }
        if case let .finished(result) = event {
            inflight.removeValue(forKey: url)
            if case let .success(data) = result, data.count <= cache.totalCostLimit {
                cache.setObject(CachedImage(data: data), forKey: url as NSURL, cost: data.count)
            }
        }

        for subscriber in Array(flight.subscribers.values) where !subscriber.load.isCancelled {
            if case .finished = event {
                subscriber.load.cancellation = nil
            }
            subscriber.handler(event)
        }
    }
}

/// URLSession 以串行后台队列调用委托。传输状态和压缩字节均归该队列。
private final class ImageDownloadDelegate: NSObject, URLSessionDataDelegate, @unchecked Sendable {
    typealias Emit = @Sendable (JobsAsyncUIKitImageLoadEvent) -> Void

    private final class Transfer {
        let emit: Emit
        var data = Data()
        var expectedBytes: Int64 = 0
        var lastProgress: Double = 0
        var failure: JobsAsyncUIKitImageLoadError?

        init(emit: @escaping Emit) {
            self.emit = emit
        }
    }

    let queue = OperationQueue()
    private let byteLimit: Int
    private var transfers: [Int: Transfer] = [:]

    init(byteLimit: Int) {
        self.byteLimit = byteLimit
        super.init()
        queue.name = "JobsAsyncUIKit.image-download"
        queue.qualityOfService = .utility
        queue.maxConcurrentOperationCount = 1
    }

    func start(_ task: URLSessionDataTask, emit: @escaping Emit) {
        queue.addOperation { [self] in
            guard task.state == .suspended else {
                return
            }
            transfers[task.taskIdentifier] = Transfer(emit: emit)
            task.resume()
        }
    }

    func urlSession(_ session: URLSession, dataTask: URLSessionDataTask, didReceive response: URLResponse,
                    completionHandler: @escaping @Sendable (URLSession.ResponseDisposition) -> Void) {
        let id = dataTask.taskIdentifier
        guard let transfer = transfers[id] else {
            completionHandler(.cancel)
            return
        }

        if let response = response as? HTTPURLResponse {
            if !(200...299).contains(response.statusCode) {
                transfer.failure = .httpStatus(response.statusCode)
            } else if response.expectedContentLength > Int64(byteLimit) {
                transfer.failure = .exceedsByteLimit
            }
            transfer.expectedBytes = response.expectedContentLength
        } else {
            transfer.failure = .invalidResponse
        }
        completionHandler(transfer.failure == nil ? .allow : .cancel)
    }

    func urlSession(_ session: URLSession, dataTask: URLSessionDataTask, didReceive data: Data) {
        let id = dataTask.taskIdentifier
        guard let transfer = transfers[id], transfer.failure == nil else {
            return
        }
        if data.count > byteLimit - transfer.data.count {
            transfer.failure = .exceedsByteLimit
            transfer.data = Data()
            dataTask.cancel()
            return
        }

        transfer.data.append(data)
        if transfer.expectedBytes > 0 {
            let fraction = min(0.99, Double(transfer.data.count) / Double(transfer.expectedBytes))
            if fraction - transfer.lastProgress >= 0.02 {
                transfer.lastProgress = fraction
                transfer.emit(.progress(fraction))
            }
        }
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: (any Error)?) {
        guard let transfer = transfers.removeValue(forKey: task.taskIdentifier) else {
            return
        }
        if let failure = transfer.failure {
            transfer.emit(.finished(.failure(failure)))
        } else if let error {
            transfer.emit(.finished(.failure(.transport((error as NSError).code))))
        } else if let image = CGImageSourceCreateWithData(transfer.data as CFData, nil),
                  CGImageSourceGetCount(image) > 0 {
            transfer.emit(.finished(.success(transfer.data)))
        } else {
            transfer.emit(.finished(.failure(.invalidImage)))
        }
    }
}
