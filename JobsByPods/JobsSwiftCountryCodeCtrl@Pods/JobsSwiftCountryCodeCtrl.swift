//
//  JobsSwiftCountryCodeCtrl.swift
//  JobsSwiftCountryCodeCtrl
//
//  Created by Jobs on 2026年6月25日，星期四.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import SnapKit               // 自动布局约束
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBaseDefines  // 基础常量与系统工具

public typealias JobsSwiftCountryCodeHandler = (_ countryName: String, _ code: String) -> Void

public protocol JobsSwiftCountryCodeCtrlDelegate: AnyObject {

    func jobsSwiftCountryCodeCtrl(_ controller: JobsSwiftCountryCodeCtrl,
                                  didSelectCountryName countryName: String,
                                  code: String)
}

public final class JobsSwiftCountryCodeCtrl: UIViewController {

    public struct Appearance {
        let background: UIColor
        let row: UIColor
        let title: UIColor
        let detail: UIColor
        let separator: UIColor
        let index: UIColor
        let selection: UIColor

        public init(background: UIColor, row: UIColor, title: UIColor, detail: UIColor,
                    separator: UIColor, index: UIColor, selection: UIColor) {
            self.background = background
            self.row = row
            self.title = title
            self.detail = detail
            self.separator = separator
            self.index = index
            self.selection = selection
        }
    }

    public struct Country {

        public let countryName: String
        public let code: String
        public let regionCode: String

        public var localizedName: String {
            JobsSwiftCountryCodeCtrl.localizedCountryName(for: regionCode,
                                                          fallback: countryName)
        }

        public var flag: String {
            if regionCode == "TW" {
                return "🇹🇼"
            }
            let regionalIndicatorOffset: UInt32 = 127397
            let scalars = regionCode.uppercased().unicodeScalars.compactMap {
                UnicodeScalar(regionalIndicatorOffset + $0.value)
            }
            guard scalars.count == 2 else {
                return "🏳️"
            }
            return String(String.UnicodeScalarView(scalars))
        }

        public var displayName: String {
            "\(flag) \(localizedName)"
        }

        fileprivate init(countryName: String,
                         code: String,
                         regionCode: String) {
            self.countryName = countryName
            self.code = code
            self.regionCode = regionCode
        }
    }

    public weak var countryCodeDelegate: JobsSwiftCountryCodeCtrlDelegate?
    public var countryCodeHandler: JobsSwiftCountryCodeHandler?
    public var countrySelectionHandler: ((Country) -> Void)?
    public var appearance: Appearance? {
        didSet {
            if isViewLoaded {
                applyAppearance()
                tableView.byReloadData()
            }
        }
    }

    public static var selectedCountry: Country? {
        let userDefaults = UserDefaults.standard
        guard let countryName = userDefaults.string(forKey: selectedCountryNameKey),
              let code = userDefaults.string(forKey: selectedCountryCodeKey),
              let regionCode = userDefaults.string(forKey: selectedCountryRegionCodeKey),
              !countryName.isEmpty,
              !code.isEmpty,
              !regionCode.isEmpty else {
            return nil
        }
        return Country(countryName: countryName,
                       code: code,
                       regionCode: regionCode)
    }

    private static var selectedCountryNameKey: String {
        selectionPreferenceKey("com.jobs.JobsSwiftCountryCodeCtrl.selectedCountryName")
    }
    private static var selectedCountryCodeKey: String {
        selectionPreferenceKey("com.jobs.JobsSwiftCountryCodeCtrl.selectedCountryCode")
    }
    private static var selectedCountryRegionCodeKey: String {
        selectionPreferenceKey("com.jobs.JobsSwiftCountryCodeCtrl.selectedCountryRegionCode")
    }

    private static func selectionPreferenceKey(_ original: String) -> String {
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            return "jobs.coverage." + original
        }
        #endif
        return original
    }

    private var sortedNameDict: [String: [String]] = [:]
    private lazy var indexArray: [String] = {
        sortedNameDict.keys.sorted()
    }()

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .grouped)
            .byDelegate(self)
            .byDataSource(self)
            .byRowHeight(44)
            .bySeparatorStyle(.singleLine)
            .byShowsVerticalScrollIndicator(false)
            .byShowsHorizontalScrollIndicator(false)
            .bySectionIndexBackgroundColor(JobsCor.clear)
            .byAddTo(view) { [unowned self] make in
                make.left.right.bottom.equalToSuperview()
                make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            }
    }()

    public override func viewDidLoad() {
        super.viewDidLoad()
        sortedNameDict = loadCountryCodeDictionary()
        applyAppearance()
        tableView.byAccessibilityIdentifier("jobs.country.list")
            .byVisible(true)
    }
}

private extension JobsSwiftCountryCodeCtrl {

    func applyAppearance() {
        let background = appearance?.background ?? JobsCor.systemGroupedBackground
        view.byBackgroundColor(background)
        tableView.byBackgroundColor(background)
            .bySeparatorColor(appearance?.separator ?? JobsCor.separator)
            .bySectionIndexColor(appearance?.index ?? JobsCor.systemBlue)
            .bySectionIndexTrackingBackgroundColor(appearance?.selection ?? JobsCor.tertiarySystemFill)
    }

    var plistName: String {
        let language = LanguageManager.shared.currentLanguageCode.lowercased()
        return language.hasPrefix("zh") ? "sortedNameCH" : "sortedNameEN"
    }

    func loadCountryCodeDictionary() -> [String: [String]] {
        #if SWIFT_PACKAGE
        let bundles = [Bundle.module,
                       Bundle.main]
        #else
        let bundles = [Bundle(for: JobsSwiftCountryCodeCtrl.self),
                       Bundle.main]
        #endif
        for bundle in bundles {
            if let url = bundle.url(forResource: plistName,
                                    withExtension: "plist"),
               let dict = NSDictionary(contentsOf: url) as? [String: [String]] {
                return dict
            }
            if let url = bundle.url(forResource: plistName,
                                    withExtension: "plist",
                                    subdirectory: "JobsSwiftCountryCodeCtrl@plist"),
               let dict = NSDictionary(contentsOf: url) as? [String: [String]] {
                return dict
            }
        }
        return [:]
    }

    func countryInfo(at indexPath: IndexPath) -> Country? {
        guard indexArray.indices.contains(indexPath.section) else {
            return nil
        }
        let key = indexArray[indexPath.section]
        guard let rows = sortedNameDict[key],
              rows.indices.contains(indexPath.row) else {
            return nil
        }
        let row = rows[indexPath.row]
        guard let separatorRange = row.range(of: "+",
                                             options: .backwards) else {
            return nil
        }
        let countryName = String(row[..<separatorRange.lowerBound])
            .trimmingCharacters(in: .whitespacesAndNewlines)
        let code = String(row[separatorRange.upperBound...])
            .trimmingCharacters(in: .whitespacesAndNewlines)
        guard let regionCode = Self.regionCode(for: countryName) else {
            return nil
        }
        return Country(countryName: countryName,
                       code: code,
                       regionCode: regionCode)
    }

    func selectCountry(at indexPath: IndexPath) {
        guard let country = countryInfo(at: indexPath) else {
            return
        }
        Self.saveSelectedCountry(country)
        countryCodeDelegate?.jobsSwiftCountryCodeCtrl(self,
                                                      didSelectCountryName: country.countryName,
                                                      code: country.code)
        countryCodeHandler?(country.countryName,
                            country.code)
        countrySelectionHandler?(country)
        if let navigationController {
            navigationController.popViewController(animated: true)
        } else {
            presentingViewController?.dismiss(animated: true)
        }
    }

    static func saveSelectedCountry(_ country: Country) {
        let userDefaults = UserDefaults.standard
        userDefaults.set(country.countryName,
                         forKey: selectedCountryNameKey)
        userDefaults.set(country.code,
                         forKey: selectedCountryCodeKey)
        userDefaults.set(country.regionCode,
                         forKey: selectedCountryRegionCodeKey)
        userDefaults.synchronize()
    }

    static func localizedCountryName(for regionCode: String,
                                     fallback: String) -> String {
        let locale = Locale(identifier: LanguageManager.shared.currentLanguageCode)
        let localizedName = locale.localizedString(forRegionCode: regionCode)?
            .trimmingCharacters(in: .whitespacesAndNewlines)
        guard let localizedName,
              !localizedName.isEmpty else {
            return fallback
        }
        return localizedName
    }

    static func regionCode(for countryName: String) -> String? {
        regionCodeByCountryName[normalizedCountryName(countryName)]
    }

    static func normalizedCountryName(_ countryName: String) -> String {
        countryName
            .folding(options: [.caseInsensitive, .diacriticInsensitive, .widthInsensitive],
                     locale: Locale(identifier: "en_US_POSIX"))
            .unicodeScalars
            .filter {
                CharacterSet.alphanumerics.contains($0)
            }
            .map(String.init)
            .joined()
    }

    static let regionCodeAliases: [String: String] = [
        "中国": "CN", "中国台湾": "TW", "中国澳门": "MO", "中国香港": "HK",
        "中非": "CF", "刚果": "CG", "刚果民主共和国": "CD", "加那利群岛": "IC",
        "千里达及托巴哥": "TT", "密克罗尼西亚联邦": "FM", "巴勒斯坦": "PS",
        "布基拉法索": "BF", "格陵兰岛": "GL", "波黑": "BA", "留尼旺岛": "RE",
        "荷属安的列斯": "CW", "蒙塞拉特岛": "MS", "西萨摩亚": "WS", "阿森松": "AC",
        "阿鲁巴岛": "AW", "马其顿": "MK",
        "Antigua and Barbuda": "AG", "Bosnia and Herzegovina": "BA",
        "British Indian Ocean Territory": "IO", "Brunei Darussalam": "BN", "China": "CN",
        "Czech Republic": "CZ", "Macedonia": "MK", "Myanmar": "MM",
        "Saint Barthélemy": "BL", "Saint Helena": "SH", "Saint Kitts and Nevis": "KN",
        "Saint Lucia": "LC", "Saint Martin": "MF", "Saint Pierre and Miquelon": "PM",
        "Saint Vincent and the Grenadines": "VC", "Svalbard and Jan Mayen": "SJ",
        "Swaziland": "SZ", "São Tomé and Príncipe": "ST", "Trinidad and Tobago": "TT",
        "Turkey": "TR", "Turks and Caicos Islands": "TC", "Virgin Islands, British": "VG",
        "Virgin Islands, U.S.": "VI", "Wallis and Futuna": "WF"
    ]

    static let regionCodeByCountryName: [String: String] = {
        let locales = ["en_US",
                       "en_GB",
                       "zh_Hans_CN",
                       "zh_Hant_TW",
                       "zh_Hant_HK"]
            .map(Locale.init(identifier:))
        let regionCodes: [String]
        if #available(iOS 16.0, *) {
            regionCodes = Locale.Region.isoRegions.map(\.identifier)
        } else {
            regionCodes = Locale.isoRegionCodes
        }
        var result: [String: String] = [:]
        for regionCode in regionCodes {
            for locale in locales {
                guard let countryName = locale.localizedString(forRegionCode: regionCode) else {
                    continue
                }
                let key = normalizedCountryName(countryName)
                if result[key] == nil {
                    result[key] = regionCode
                }
            }
        }
        regionCodeAliases.forEach {
            result[normalizedCountryName($0.key)] = $0.value
        }
        return result
    }()
}

extension JobsSwiftCountryCodeCtrl: UITableViewDataSource {

    public func numberOfSections(in tableView: UITableView) -> Int {
        indexArray.count
    }

    public func tableView(_ tableView: UITableView,
                          numberOfRowsInSection section: Int) -> Int {
        guard indexArray.indices.contains(section) else {
            return 0
        }
        return sortedNameDict[indexArray[section]]?.count ?? 0
    }

    public func tableView(_ tableView: UITableView,
                          cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let identifier = "JobsSwiftCountryCodeCtrlCell"
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier)
            ?? UITableViewCell(style: .subtitle,
                               reuseIdentifier: identifier)
        let country = countryInfo(at: indexPath)
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            cell.byAccessibilityIdentifier(country.map { "jobs.country.option." + $0.regionCode })
        }
        #endif
        let background = appearance?.row ?? JobsCor.secondarySystemGroupedBackground
        return cell
            .bySelectionStyle(.none)
            .byBackgroundColor(background)
            .byContentView {
                $0.byBackgroundColor(background)
            }
            .byText(country?.displayName)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .regular))
            .byTitleCor(appearance?.title ?? JobsCor.label)
            .byDetailText(country.map {
            "+\($0.code)"
        })
            .byDetailTitleFont(JobsFont.systemFont(ofSize: 12,
                                                   weight: .regular))
            .byDetailTitleCor(appearance?.detail ?? JobsCor.secondaryLabel)
    }

    public func sectionIndexTitles(for tableView: UITableView) -> [String]? {
        tableView === self.tableView ? indexArray : nil
    }

    public func tableView(_ tableView: UITableView,
                          sectionForSectionIndexTitle title: String,
                          at index: Int) -> Int {
        tableView === self.tableView ? index : 0
    }
}

extension JobsSwiftCountryCodeCtrl: UITableViewDelegate {

    public func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        guard let appearance, let header = view as? UITableViewHeaderFooterView,
              indexArray.indices.contains(section) else {
            return
        }
        var content = header.defaultContentConfiguration()
        content.text = indexArray[section]
        content.textProperties.color = appearance.detail
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = appearance.background
        header.backgroundConfiguration = background
    }

    public func tableView(_ tableView: UITableView,
                          heightForHeaderInSection section: Int) -> CGFloat {
        section == 0 ? 0.01 : 30
    }

    public func tableView(_ tableView: UITableView,
                          titleForHeaderInSection section: Int) -> String? {
        indexArray.indices.contains(section) ? indexArray[section] : nil
    }

    public func tableView(_ tableView: UITableView,
                          didSelectRowAt indexPath: IndexPath) {
        selectCountry(at: indexPath)
    }
}
