//
//  JobsVoicePlaybackBar.swift
//  JobsVoicePlayback
//
//  Created by Jobs on 2026年11月27日，星期五.
//

import UIKit
import SnapKit       // 自动布局约束
import JobsByUIKit   // UIKit 控件与配置封装
import JobsSwiftDSL  // 链式配置扩展

@MainActor
public final class JobsVoicePlaybackBar: UIView {
    public var onToggle: (() -> Void)?
    public var onChangeRate: (() -> Void)?
    public var onClose: (() -> Void)?
    public var playLabel = ""
    public var pauseLabel = ""
    public var rateLabel = ""
    public var closeLabel = "" {
        didSet { close.byAccessibilityLabel(closeLabel) }
    }

    private var displayedPlaying: Bool?

    private lazy var toggle = UIButton.sys().byAccessibilityIdentifier("voice.playback.toggle")
        .onTap { [weak self] _ in self?.onToggle?() }
    private lazy var rate = UIButton.sys().byAccessibilityIdentifier("voice.playback.rate")
        .onTap { [weak self] _ in self?.onChangeRate?() }
    private lazy var close = UIButton.sys().byImage(UIImage(systemName: "xmark"))
        .byAccessibilityIdentifier("voice.playback.close")
        .onTap { [weak self] _ in self?.onClose?() }
    private lazy var title = UILabel.jobsMake { $0.byFont(.preferredFont(forTextStyle: .subheadline)).byNumberOfLines(1) }
    private lazy var times = UILabel.jobsMake { $0.byFont(.preferredFont(forTextStyle: .caption2)).byNumberOfLines(1) }
    private lazy var progress = UIProgressView(progressViewStyle: .default)

    public override init(frame: CGRect) {
        super.init(frame: frame)
        byCornerRadius(12).byClipsToBounds(true).byAccessibilityIdentifier("voice.playback.bar")
        let details = UIStackView.jobsMake { stack in
            stack.byAxis(.vertical).bySpacing(2).byAddArrangedSubviews([title,
                                                                        times])
        }
        title.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        times.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        let row = UIStackView.jobsMake { stack in
            stack.byAxis(.horizontal).byAlignment(.center).bySpacing(4)
                .byAddArrangedSubviews([toggle,
                                        details,
                                        rate,
                                        close])
        }
        for button in [toggle,
                       rate,
                       close] {
            button.snp.makeConstraints { make in
                make.width.height.greaterThanOrEqualTo(44).priority(999)
            }
            button.setContentCompressionResistancePriority(.required, for: .horizontal)
        }
        row.byAddTo(self) { make in
            make.leading.trailing.equalToSuperview().inset(6)
            make.top.equalToSuperview().inset(2)
        }
        progress.byAddTo(self) { make in
            make.top.equalTo(row.snp.bottom).offset(2)
            make.leading.trailing.bottom.equalToSuperview()
            make.height.equalTo(2).priority(999)
        }
        setColors(panel: .secondarySystemBackground, primary: .label, secondary: .secondaryLabel, accent: .systemBlue)
        isHidden = true
    }

    public required init?(coder: NSCoder) {
        fatalError("Use init(frame:)")
    }

    public func setColors(panel: UIColor, primary: UIColor, secondary: UIColor, accent: UIColor) {
        byBackgroundColor(panel)
        toggle.byTintColor(primary)
        close.byTintColor(primary)
        rate.byTitleColor(primary)
        title.byTextColor(primary)
        times.byTextColor(secondary)
        progress.progressTintColor = accent
        progress.trackTintColor = secondary.withAlphaComponent(0.22)
    }

    @discardableResult
    public func byColors(
        panel: UIColor,
        primary: UIColor,
        secondary: UIColor,
        accent: UIColor
    ) -> Self {
        setColors(panel: panel,
                  primary: primary,
                  secondary: secondary,
                  accent: accent)
        return self
    }

    @discardableResult
    public func byPlayLabel(_ text: String) -> Self {
        playLabel = text
        return self
    }

    @discardableResult
    public func byPauseLabel(_ text: String) -> Self {
        pauseLabel = text
        return self
    }

    @discardableResult
    public func byRateLabel(_ text: String) -> Self {
        rateLabel = text
        return self
    }

    @discardableResult
    public func byCloseLabel(_ text: String) -> Self {
        closeLabel = text
        return self
    }

    @discardableResult
    public func byOnToggle(_ action: (() -> Void)?) -> Self {
        onToggle = action
        return self
    }

    @discardableResult
    public func byOnChangeRate(_ action: (() -> Void)?) -> Self {
        onChangeRate = action
        return self
    }

    @discardableResult
    public func byOnClose(_ action: (() -> Void)?) -> Self {
        onClose = action
        return self
    }

    public func show(_ state: JobsVoicePlayback.State?, title text: String) {
        if isHidden != (state == nil) {
            isHidden = state == nil
        }
        guard let state else {
            progress.setProgress(0, animated: false)
            return
        }
        if title.text != text {
            title.byText(text)
        }
        let clock = Self.clock(state.elapsed) + " / " + Self.clock(state.duration)
        if times.text != clock {
            times.byText(clock)
        }
        let label = state.isPlaying ? pauseLabel : playLabel
        if displayedPlaying != state.isPlaying || toggle.accessibilityLabel != label {
            displayedPlaying = state.isPlaying
            toggle.byImage(UIImage(systemName: state.isPlaying ? "pause.fill" : "play.fill"))
                .byAccessibilityLabel(label)
        }
        let speed = Self.speedLabel(state.rate)
        if rate.accessibilityValue != speed || rate.accessibilityLabel != rateLabel {
            rate.byTitle(speed).byAccessibilityLabel(rateLabel)
            rate.accessibilityValue = speed
        }
        if state.duration > 0 {
            progress.setProgress(Float(state.elapsed / state.duration), animated: false)
        }
    }

    public static func clock(_ time: TimeInterval) -> String {
        let seconds = time.isFinite && time > 0 ? Int(time) : 0
        return String(format: "%d:%02d", seconds / 60, seconds % 60)
    }

    private static func speedLabel(_ speed: Float) -> String {
        return String(Int(speed)) + "×"
    }
}
