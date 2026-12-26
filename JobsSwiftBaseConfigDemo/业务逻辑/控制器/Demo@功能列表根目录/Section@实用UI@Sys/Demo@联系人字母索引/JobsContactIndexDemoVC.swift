//
//  JobsContactIndexDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月28日，星期六.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsContactIndex      // 联系人索引控件

@MainActor
final class JobsContactIndexDemoVC: UIViewController {
    private lazy var contacts = {
        let controller = JobsIndexedContactsViewController(contacts: ["Alice Lin",
                                                                      "Amelia Zheng",
                                                                      "Benjamin Wu",
                                                                      "Beatrice Lou",
                                                                      "Caroline Zhao",
                                                                      "Christopher Lau",
                                                                      "Daisy Young",
                                                                      "Dylan Xu",
                                                                      "Eleanor Han",
                                                                      "Ethan Sun",
                                                                      "Faye Wang",
                                                                      "Felix Chen",
                                                                      "Grace Fang",
                                                                      "George Ho",
                                                                      "Hannah Lee",
                                                                      "Henry Du",
                                                                      "Iris Yu",
                                                                      "Isaac Zhou",
                                                                      "Julia Song",
                                                                      "Jonah Wei",
                                                                      "Katherine Yuan",
                                                                      "Kevin Cao",
                                                                      "Lena Hu",
                                                                      "Lucas Bai",
                                                                      "Mia Gu",
                                                                      "Miles Li",
                                                                      "Nina Luo",
                                                                      "Noah Qiu",
                                                                      "Olivia Ma",
                                                                      "Owen Pan",
                                                                      "Penny Wu",
                                                                      "Peter Huang",
                                                                      "Quinn Tian",
                                                                      "Quentin Jin",
                                                                      "Rita Mu",
                                                                      "Ryan Mo",
                                                                      "Sarah Gao",
                                                                      "Samuel Wen",
                                                                      "Tina Shi",
                                                                      "Theo Yun",
                                                                      "Uma Tong",
                                                                      "Uriah Zhu",
                                                                      "Vera Fang",
                                                                      "Victor Cai",
                                                                      "Wendy Pan",
                                                                      "William Lu",
                                                                      "Xavier Chen",
                                                                      "Xenia Xu",
                                                                      "Yara Zou",
                                                                      "Yvonne Du",
                                                                      "Zoe Liu",
                                                                      "Zion Lam",
                                                                      "王小明",
                                                                      "陈小雨",
                                                                      "李梅",
                                                                      "张悦",
                                                                      "123 Studio",
                                                                      "👩🏽‍💻 Studio",])
        controller.contactSelectionHandler = { [weak self] name in
            guard let window = self?.view.window else {
                return
            }
            JobsToast.show(text: name, in: window, config: .init().byDuration(2.6))
        }
        return controller
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "联系人字母索引".tr)
        view.byBackgroundColor(.systemBackground)
        addChild(contacts)
        contacts.view.byAddTo(view) { [unowned self] make in
            make.top.equalTo(self.gk_navigationBar.snp.bottom)
            make.leading.trailing.bottom.equalTo(self.view.safeAreaLayoutGuide)
        }
        contacts.didMove(toParent: self)
    }
}
