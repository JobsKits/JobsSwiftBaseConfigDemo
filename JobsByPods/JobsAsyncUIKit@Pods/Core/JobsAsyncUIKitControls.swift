//
//  JobsAsyncUIKitControls.swift
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import AVKit
import UIKit
import AVFoundation
import UniformTypeIdentifiers

/// 在主线程创建原生交互宿主。文本、图片与图形的后台绘制使用 `renderView()`。
@MainActor
public enum JobsAsyncUIKitControls {
    public static func view() -> UIView {
        return UIView()
    }

    public static func label() -> UILabel {
        return UILabel()
    }

    public static func imageView() -> UIImageView {
        return UIImageView()
    }

    public static func renderView() -> JobsAsyncUIKitRenderView {
        return JobsAsyncUIKitRenderView(frame: .zero)
    }

    public static func effectView(effect: UIVisualEffect?) -> UIVisualEffectView {
        return UIVisualEffectView(effect: effect)
    }

    public static func activityIndicator(style: UIActivityIndicatorView.Style = .medium) -> UIActivityIndicatorView {
        return UIActivityIndicatorView(style: style)
    }

    public static func progressView(style: UIProgressView.Style = .default) -> UIProgressView {
        return UIProgressView(progressViewStyle: style)
    }

    public static func pageControl() -> UIPageControl {
        return UIPageControl()
    }

    public static func listContentView(configuration: UIListContentConfiguration) -> UIListContentView {
        return UIListContentView(configuration: configuration)
    }

    @available(iOS 17.0, *)
    public static func contentUnavailableView(configuration: UIContentUnavailableConfiguration) -> UIContentUnavailableView {
        return UIContentUnavailableView(configuration: configuration)
    }

    @available(iOS 26.0, *)
    public static func backgroundExtensionView() -> UIBackgroundExtensionView {
        return UIBackgroundExtensionView()
    }

    public static func control() -> UIControl {
        return UIControl()
    }

    public static func button(type: UIButton.ButtonType = .system) -> UIButton {
        return UIButton(type: type)
    }

    public static func toggle() -> UISwitch {
        return UISwitch()
    }

    public static func slider() -> UISlider {
        return UISlider()
    }

    public static func stepper() -> UIStepper {
        return UIStepper()
    }

    public static func segmentedControl(items: [Any]?) -> UISegmentedControl {
        return UISegmentedControl(items: items)
    }

    public static func textField() -> UITextField {
        return UITextField()
    }

    public static func textView() -> UITextView {
        return UITextView()
    }

    public static func searchBar() -> UISearchBar {
        return UISearchBar()
    }

    public static func pickerView() -> UIPickerView {
        return UIPickerView()
    }

    public static func datePicker() -> UIDatePicker {
        return UIDatePicker()
    }

    public static func colorWell() -> UIColorWell {
        return UIColorWell()
    }

    @available(iOS 16.0, *)
    public static func calendarView() -> UICalendarView {
        return UICalendarView()
    }

    @available(iOS 16.0, *)
    public static func pasteControl(configuration: UIPasteControl.Configuration) -> UIPasteControl {
        return UIPasteControl(configuration: configuration)
    }

    public static func inputView(style: UIInputView.Style = .keyboard) -> UIInputView {
        return UIInputView(frame: .zero, inputViewStyle: style)
    }

    public static func tableView(style: UITableView.Style = .plain) -> UITableView {
        return UITableView(frame: .zero, style: style)
    }

    public static func scrollView() -> UIScrollView {
        return UIScrollView()
    }

    public static func collectionView(layout: UICollectionViewLayout) -> UICollectionView {
        return UICollectionView(frame: .zero, collectionViewLayout: layout)
    }

    public static func stackView(arrangedSubviews: [UIView] = []) -> UIStackView {
        return UIStackView(arrangedSubviews: arrangedSubviews)
    }

    public static func tableViewController(style: UITableView.Style = .plain) -> UITableViewController {
        return UITableViewController(style: style)
    }

    public static func collectionViewController(layout: UICollectionViewLayout) -> UICollectionViewController {
        return UICollectionViewController(collectionViewLayout: layout)
    }

    public static func viewController() -> UIViewController {
        return UIViewController()
    }

    public static func navigationController(root: UIViewController) -> UINavigationController {
        return UINavigationController(rootViewController: root)
    }

    public static func tabBarController() -> UITabBarController {
        return UITabBarController()
    }

    public static func splitViewController(style: UISplitViewController.Style = .doubleColumn) -> UISplitViewController {
        return UISplitViewController(style: style)
    }

    public static func pageViewController(transitionStyle: UIPageViewController.TransitionStyle = .scroll,
                                          orientation: UIPageViewController.NavigationOrientation = .horizontal) -> UIPageViewController {
        return UIPageViewController(transitionStyle: transitionStyle, navigationOrientation: orientation)
    }

    public static func refreshControl() -> UIRefreshControl {
        return UIRefreshControl()
    }

    public static func tableCell(style: UITableViewCell.CellStyle = .default, reuseIdentifier: String? = nil) -> UITableViewCell {
        return UITableViewCell(style: style, reuseIdentifier: reuseIdentifier)
    }

    public static func navigationBar() -> UINavigationBar {
        return UINavigationBar()
    }

    public static func tabBar() -> UITabBar {
        return UITabBar()
    }

    public static func toolbar() -> UIToolbar {
        return UIToolbar()
    }

    public static func navigationItem(title: String) -> UINavigationItem {
        return UINavigationItem(title: title)
    }

    public static func tabBarItem(title: String?, image: UIImage?, selectedImage: UIImage? = nil) -> UITabBarItem {
        return UITabBarItem(title: title, image: image, selectedImage: selectedImage)
    }

    public static func barButtonItem(title: String?, style: UIBarButtonItem.Style = .plain) -> UIBarButtonItem {
        return UIBarButtonItem(title: title, style: style, target: nil, action: nil)
    }

    public static func barButtonItem(systemItem: UIBarButtonItem.SystemItem) -> UIBarButtonItem {
        return UIBarButtonItem(barButtonSystemItem: systemItem, target: nil, action: nil)
    }

    public static func barButtonItem(customView: UIView) -> UIBarButtonItem {
        return UIBarButtonItem(customView: customView)
    }

    public static func searchController(results: UIViewController? = nil) -> UISearchController {
        return UISearchController(searchResultsController: results)
    }

    public static func alert(title: String?, message: String?, style: UIAlertController.Style = .alert) -> UIAlertController {
        return UIAlertController(title: title, message: message, preferredStyle: style)
    }

    public static func shareSheet(items: [Any]) -> UIActivityViewController {
        return UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    public static func colorPicker() -> UIColorPickerViewController {
        return UIColorPickerViewController()
    }

    public static func fontPicker(configuration: UIFontPickerViewController.Configuration) -> UIFontPickerViewController {
        return UIFontPickerViewController(configuration: configuration)
    }

    public static func imagePicker() -> UIImagePickerController {
        return UIImagePickerController()
    }

    public static func documentPicker(types: [UTType], asCopy: Bool) -> UIDocumentPickerViewController {
        return UIDocumentPickerViewController(forOpeningContentTypes: types, asCopy: asCopy)
    }

    public static func videoPlayer() -> AVPlayerViewController {
        return AVPlayerViewController()
    }
}

public extension AVPlayerViewController {
    @discardableResult
    func byPlayer(_ player: AVPlayer?) -> Self {
        self.player = player
        return self
    }
}
