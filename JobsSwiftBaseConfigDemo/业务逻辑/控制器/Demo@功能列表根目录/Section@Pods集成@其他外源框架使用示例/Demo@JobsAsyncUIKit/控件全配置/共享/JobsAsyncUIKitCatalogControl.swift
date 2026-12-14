//
//  JobsAsyncUIKitCatalogControl.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

enum JobsAsyncUIKitCatalogControl: String {
    case table = "UITableView"
    case scroll = "UIScrollView"
    case collection = "UICollectionView"
    case navigation = "UINavigationController"
    case controller = "UIViewController"
    case tabController = "UITabBarController"
    case splitController = "UISplitViewController"
    case pageController = "UIPageViewController"
    case stack = "UIStackView"
    case tableController = "UITableViewController"
    case collectionController = "UICollectionViewController"

    case view = "UIView"
    case label = "UILabel"
    case image = "UIImageView"
    case visualEffect = "UIVisualEffectView"
    case activity = "UIActivityIndicatorView"
    case progress = "UIProgressView"
    case pageControl = "UIPageControl"
    case listContent = "UIListContentView"
    case unavailable = "UIContentUnavailableView"
    case backgroundExtension = "UIBackgroundExtensionView"
    case networkImage = "JobsAsyncUIKitImageLoader"

    case control = "UIControl"
    case button = "UIButton"
    case toggle = "UISwitch"
    case slider = "UISlider"
    case stepper = "UIStepper"
    case segment = "UISegmentedControl"
    case textField = "UITextField"
    case textView = "UITextView"
    case searchBar = "UISearchBar"
    case picker = "UIPickerView"
    case datePicker = "UIDatePicker"
    case colorWell = "UIColorWell"
    case calendar = "UICalendarView"
    case paste = "UIPasteControl"
    case inputView = "UIInputView"

    case tableCell = "UITableViewCell"
    case tableHeader = "UITableViewHeaderFooterView"
    case collectionCell = "UICollectionViewCell"
    case listCell = "UICollectionViewListCell"
    case collectionReusable = "UICollectionReusableView"
    case refresh = "UIRefreshControl"

    case navigationBar = "UINavigationBar"
    case tabBar = "UITabBar"
    case toolbar = "UIToolbar"
    case barButton = "UIBarButtonItem"
    case tabBarItem = "UITabBarItem"
    case searchController = "UISearchController"
    case alert = "UIAlertController"
    case activityController = "UIActivityViewController"
    case colorPicker = "UIColorPickerViewController"
    case fontPicker = "UIFontPickerViewController"
    case imagePicker = "UIImagePickerController"
    case documentPicker = "UIDocumentPickerViewController"

    var availabilityNote: String? {
        switch self {
        case .calendar, .paste:
            return "iOS 16+"
        case .unavailable:
            return "iOS 17+"
        case .backgroundExtension:
            return "iOS 26+"
        default:
            return nil
        }
    }

    var itemIdentifier: String {
        return "jobs.asyncUIKit.controls.item.\(rawValue)"
    }

    var exampleIdentifier: String {
        return "jobs.asyncUIKit.controls.example.\(rawValue)"
    }
}
