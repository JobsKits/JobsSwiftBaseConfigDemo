//
//  JobsAsyncUIKitImageLoaderTests.swift
//  JobsAsyncUIKit
//  Created by Jobs on 2026年12月3日，星期四.
//

import UIKit
import XCTest
import JobsAsyncUIKit  // 异步界面组件

final class JobsAsyncUIKitImageLoaderTests: XCTestCase {
    @MainActor
    func testCoalescedDownloadSurvivesCancellationAndCachesResult() async {
        let data = UIGraphicsImageRenderer(size: CGSize(width: 2, height: 2)).pngData { context in
            UIColor.systemBlue.setFill()
            context.fill(CGRect(x: 0, y: 0, width: 2, height: 2))
        }
        let url = makeFixtureURL()
        ImageLoaderStub.registry.install(data, at: url)
        defer { ImageLoaderStub.registry.remove(url) }

        let loader = makeLoader()
        defer { withExtendedLifetime(loader) {} }
        var callbacksForCancelledLoad = 0
        let cancelled = loader.load(url) { _ in
            callbacksForCancelledLoad += 1
        }
        let finished = expectation(description: "共同下载的第二个订阅正常完成")
        var progress = [Double]()
        loader.load(url) { event in
            XCTAssertTrue(Thread.isMainThread)
            switch event {
            case let .progress(fraction):
                progress.append(fraction)
            case let .finished(result):
                XCTAssertEqual(try? result.get(), data)
                finished.fulfill()
            }
        }
        cancelled.cancel()
        let firstResult = await XCTWaiter.fulfillment(of: [finished], timeout: 15)
        guard firstResult == .completed else {
            XCTFail("本地 URLProtocol 的合并请求未完成。")
            return
        }
        XCTAssertEqual(ImageLoaderStub.registry.requestCount(url), 1)
        XCTAssertEqual(callbacksForCancelledLoad, 0)
        XCTAssertTrue(progress.allSatisfy { (0...1).contains($0) })
        XCTAssertEqual(progress, progress.sorted())

        let cached = expectation(description: "再次订阅读取同一份已校验的内存数据")
        let cancelledCached = loader.load(url) { _ in
            callbacksForCancelledLoad += 1
        }
        cancelledCached.cancel()
        loader.load(url) { event in
            if case let .finished(result) = event {
                XCTAssertEqual(try? result.get(), data)
                cached.fulfill()
            }
        }
        let cacheResult = await XCTWaiter.fulfillment(of: [cached], timeout: 15)
        XCTAssertEqual(cacheResult, .completed)
        XCTAssertEqual(ImageLoaderStub.registry.requestCount(url), 1)
        XCTAssertEqual(callbacksForCancelledLoad, 0)
    }

    @MainActor
    func testByteBudgetRejectsResponseBeforeDecode() async {
        let url = makeFixtureURL()
        ImageLoaderStub.registry.install(Data(repeating: 0xAB, count: 128), at: url)
        defer { ImageLoaderStub.registry.remove(url) }

        let loader = makeLoader(maximumResponseBytes: 32)
        let finished = expectation(description: "超过字节预算的响应返回明确失败")
        loader.load(url) { event in
            if case let .finished(result) = event {
                XCTAssertEqual(result, .failure(.exceedsByteLimit))
                finished.fulfill()
            }
        }
        let status = await XCTWaiter.fulfillment(of: [finished], timeout: 5)
        XCTAssertEqual(status, .completed)
    }

    @MainActor
    private func makeLoader(maximumResponseBytes: Int = 1_024) -> JobsAsyncUIKitImageLoader {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.urlCache = nil
        configuration.protocolClasses = [ImageLoaderStub.self]
        return JobsAsyncUIKitImageLoader(configuration: configuration, maximumResponseBytes: maximumResponseBytes)
    }

    private func makeFixtureURL() -> URL {
        URL(string: "https://jobs-image-tests.invalid/\(UUID().uuidString)")!
    }
}

nonisolated private final class ImageLoaderStub: URLProtocol, @unchecked Sendable {
    static let registry = ImageLoaderFixtureRegistry()

    override class func canInit(with request: URLRequest) -> Bool {
        request.url?.host == "jobs-image-tests.invalid"
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {
        guard let url = request.url, let data = Self.registry.started(url),
              let response = HTTPURLResponse(url: url, statusCode: 200, httpVersion: "HTTP/1.1",
                                             headerFields: ["Content-Type": "image/png",
                                                            "Content-Length": String(data.count)]) else {
            client?.urlProtocol(self, didFailWithError: URLError(.resourceUnavailable))
            return
        }
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: data)
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}

nonisolated private final class ImageLoaderFixtureRegistry: @unchecked Sendable {
    private struct Fixture {
        let data: Data
        var requestCount = 0
    }

    private let lock = NSLock()
    private var fixtures: [URL: Fixture] = [:]

    func install(_ data: Data, at url: URL) {
        lock.lock()
        defer { lock.unlock() }
        fixtures[url] = Fixture(data: data)
    }

    func started(_ url: URL) -> Data? {
        lock.lock()
        defer { lock.unlock() }
        fixtures[url]?.requestCount += 1
        return fixtures[url]?.data
    }

    func requestCount(_ url: URL) -> Int {
        lock.lock()
        defer { lock.unlock() }
        return fixtures[url]?.requestCount ?? 0
    }

    func remove(_ url: URL) {
        lock.lock()
        defer { lock.unlock() }
        fixtures.removeValue(forKey: url)
    }
}
