//
//  JobsAsyncUIKitTests.swift
//  JobsAsyncUIKit
//  Created by Jobs on 2026年12月3日，星期四.
//

import UIKit
import XCTest
import CoreText
import CoreGraphics
@testable import JobsAsyncUIKit  // 异步界面组件

final class JobsAsyncUIKitTests: XCTestCase {
    @MainActor
    func testNativeControlFactoriesHonorStylesAndTheNavigationRoot() {
        let table = JobsAsyncUIKitControls.tableView(style: .insetGrouped)
        let layout = UICollectionViewFlowLayout()
        let collection = JobsAsyncUIKitControls.collectionView(layout: layout)
        let root = JobsAsyncUIKitControls.viewController()
        let navigation = JobsAsyncUIKitControls.navigationController(root: root)

        XCTAssertEqual(table.style, .insetGrouped)
        XCTAssertTrue(collection.collectionViewLayout === layout)
        XCTAssertTrue(navigation.topViewController === root)
        XCTAssertEqual(JobsAsyncUIKitControls.renderView().renderState, .idle)
    }

    @MainActor
    func testLateGenerationCannotRepaintReusedView() async throws {
        let scheduler = ManualRenderScheduler()
        let view = JobsAsyncUIKitRenderView(frame: CGRect(x: 0, y: 0, width: 48, height: 24),
                                            scheduler: scheduler)
        view.content = .shape(.init(fillColor: .red))
        view.layoutSubviews()
        let first = try XCTUnwrap(scheduler.removeFirst())

        view.prepareForReuse()
        view.content = .shape(.init(fillColor: .blue))
        view.layoutSubviews()
        let second = try XCTUnwrap(scheduler.removeFirst())
        XCTAssertTrue(first.ticket.requestedCancellation)
        XCTAssertEqual(view.renderState, .pending)

        let displayed = expectation(description: "Current generation displayed on main")
        view.onRenderStateChange = { state in
            if state == .displayed {
                XCTAssertTrue(Thread.isMainThread)
                displayed.fulfill()
            }
        }
        await second.runOffMain()
        await fulfillment(of: [displayed], timeout: 2)
        let current = try XCTUnwrap(view.renderedImage)

        await first.runOffMain()
        await drainMainQueue()
        XCTAssertTrue(view.renderedImage === current)
        XCTAssertEqual(view.renderState, .displayed)
    }

    @MainActor
    func testCancellationAndZeroGeometryRejectWork() async throws {
        let scheduler = ManualRenderScheduler()
        let view = JobsAsyncUIKitRenderView(frame: .zero, scheduler: scheduler)
        view.content = .shape(.init(fillColor: .red))
        view.layoutSubviews()
        XCTAssertNil(scheduler.removeFirst())

        view.frame.size = CGSize(width: 32, height: 48)
        view.layoutSubviews()
        let work = try XCTUnwrap(scheduler.removeFirst())
        view.cancelRendering()
        await work.runOffMain()
        await drainMainQueue()
        XCTAssertNil(view.renderedImage)
        XCTAssertEqual(view.renderState, .cancelled)
    }

    @MainActor
    func testMeasurementFitsLineLimitsAndInsets() async throws {
        let scheduler = ManualRenderScheduler()
        let view = JobsAsyncUIKitRenderView(frame: .zero, scheduler: scheduler)
        let declaredWidth: CGFloat = 130
        let text = "第一行 👩🏽‍💻 Cafe\u{0301}\n第二行 العربية\n第三行"
        view.content = .text(.init(text: text,
                                   numberOfLines: 1,
                                   insets: UIEdgeInsets(top: 8, left: 12, bottom: 10, right: 14),
                                   adjustsFontForContentSizeCategory: false))
        let completed = expectation(description: "Measured a constrained line")
        var measurement: CGSize?
        view.measureText(maximumWidth: declaredWidth) { size in
            measurement = size
            completed.fulfill()
        }
        let work = try XCTUnwrap(scheduler.removeFirst())
        await work.runOffMain()
        await fulfillment(of: [completed], timeout: 2)

        let size = try XCTUnwrap(measurement)
        XCTAssertGreaterThan(size.height, 18)
        XCTAssertLessThan(size.height, 55)
        XCTAssertLessThanOrEqual(size.width, declaredWidth)
        XCTAssertGreaterThan(size.width, 26)
    }

    @MainActor
    func testSystemFontSnapshotKeepsUIKitFontAndTraits() throws {
        let fonts = [UIFont.systemFont(ofSize: 17),
                     UIFont.monospacedSystemFont(ofSize: 19,
                                                 weight: .bold)]
        let fontKey = NSAttributedString.Key(kCTFontAttributeName as String)
        for font in fonts {
            let spec = JobsAsyncUIKitText(text: "0123", font: font, adjustsFontForContentSizeCategory: false)
            let snapshot = RenderText(spec: spec, traits: UITraitCollection(), direction: .leftToRight)
            let attribute = try XCTUnwrap(snapshot.makeAttributedString().attribute(fontKey, at: 0, effectiveRange: nil))
            XCTAssertEqual(CFGetTypeID(attribute as CFTypeRef), CTFontGetTypeID())
            XCTAssertTrue(CFEqual(attribute as CFTypeRef, font as CTFont))
        }

        let category = UITraitCollection(preferredContentSizeCategory: .accessibilityExtraExtraExtraLarge)
        let alreadyScaled = UIFontMetrics(forTextStyle: .body)
            .scaledFont(for: UIFont.systemFont(ofSize: 12), compatibleWith: category)
        let scaledSpec = JobsAsyncUIKitText(text: "放大字号", font: alreadyScaled)
        let scaledSnapshot = RenderText(spec: scaledSpec, traits: category, direction: .leftToRight)
        XCTAssertGreaterThan(CTFontGetSize(scaledSnapshot.fallbackFont.value), alreadyScaled.pointSize)
    }

    @MainActor
    func testTextRasterRespectsPhysicalInsetsInBothDirections() async throws {
        let geometry = try XCTUnwrap(RenderGeometry(size: CGSize(width: 160, height: 55), scale: 2))
        let text = JobsAsyncUIKitText(text: "ABC",
                                     alignment: .natural,
                                     numberOfLines: 1,
                                     insets: UIEdgeInsets(top: 8, left: 15, bottom: 4, right: 28),
                                     adjustsFontForContentSizeCategory: false)
        let traits = UITraitCollection(userInterfaceStyle: .light)
        let left = RenderText(spec: text, traits: traits, direction: .leftToRight)
        let rtlText = JobsAsyncUIKitText(text: "أهلا",
                                       alignment: .natural,
                                       numberOfLines: 1,
                                       insets: text.insets,
                                       adjustsFontForContentSizeCategory: false)
        let right = RenderText(spec: rtlText, traits: traits, direction: .rightToLeft)
        let renderedLeft = await renderText(left, geometry: geometry)
        let renderedRight = await renderText(right, geometry: geometry)
        let leftImage = try XCTUnwrap(renderedLeft)
        let rightImage = try XCTUnwrap(renderedRight)

        let leftRange = try XCTUnwrap(alphaColumnRange(leftImage))
        let rightRange = try XCTUnwrap(alphaColumnRange(rightImage))
        XCTAssertGreaterThanOrEqual(leftRange.lowerBound, 30)
        XCTAssertLessThan(leftRange.upperBound, 130)
        XCTAssertGreaterThan(rightRange.lowerBound, 160)
        XCTAssertLessThan(rightRange.upperBound, 264)
    }

    @MainActor
    func testInvalidImageSurfacesFailureWithoutLeavingStalePixels() async throws {
        let scheduler = ManualRenderScheduler()
        let view = JobsAsyncUIKitRenderView(frame: CGRect(x: 0, y: 0, width: 24, height: 24),
                                            scheduler: scheduler)
        let failed = expectation(description: "Corrupt image fails on main")
        view.onRenderStateChange = { state in
            if state == .failed {
                failed.fulfill()
            }
        }
        view.content = .image(.init(data: Data([1,
                                                2,
                                                3])))
        view.layoutSubviews()
        let work = try XCTUnwrap(scheduler.removeFirst())
        await work.runOffMain()
        await fulfillment(of: [failed], timeout: 2)
        XCTAssertNil(view.renderedImage)
    }

    @MainActor
    private func renderText(_ text: RenderText, geometry: RenderGeometry) async -> CGImage? {
        await Task.detached {
            RenderPainter.makeImage(content: .text(text), geometry: geometry, isCancelled: { false })
        }.value
    }

    private func alphaColumnRange(_ image: CGImage) -> ClosedRange<Int>? {
        guard image.bitsPerPixel == 32,
              let bytes = image.dataProvider?.data,
              let base = CFDataGetBytePtr(bytes) else {
            return nil
        }
        var first = image.width
        var last = -1
        for y in 0..<image.height {
            for x in 0..<image.width where base[y * image.bytesPerRow + x * 4 + 3] > 10 {
                first = min(first, x)
                last = max(last, x)
            }
        }
        guard first <= last else {
            return nil
        }
        return first...last
    }

    @MainActor
    private func drainMainQueue() async {
        await withCheckedContinuation { continuation in
            DispatchQueue.main.async {
                continuation.resume()
            }
        }
    }
}

private final class IgnoringCancellationTicket: RenderCancellation, @unchecked Sendable {
    private let lock = NSLock()
    private var cancellation = false

    var requestedCancellation: Bool {
        lock.withLock { cancellation }
    }

    /// 强制完成已请求取消的任务，测试过期结果仍然不能提交。
    var isCancelled: Bool {
        false
    }

    func cancel() {
        lock.withLock {
            cancellation = true
        }
    }
}

private final class ManualRenderScheduler: RenderScheduling, @unchecked Sendable {
    struct Job: Sendable {
        let ticket: IgnoringCancellationTicket
        let action: @Sendable (any RenderCancellation) -> Void

        func runOffMain() async {
            await Task.detached {
                action(ticket)
            }.value
        }
    }

    private let lock = NSLock()
    private var jobs: [Job] = []

    func submit(priority: JobsAsyncUIKitPriority,
                work: @escaping @Sendable (any RenderCancellation) -> Void) -> any RenderCancellation {
        lock.withLock {
            let ticket = IgnoringCancellationTicket()
            jobs.append(Job(ticket: ticket, action: work))
            return ticket
        }
    }

    func removeFirst() -> Job? {
        lock.withLock {
            jobs.isEmpty ? nil : jobs.removeFirst()
        }
    }
}
