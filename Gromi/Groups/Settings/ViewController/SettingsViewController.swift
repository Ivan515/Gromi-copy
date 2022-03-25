//
//  SettingsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 3.03.21.
//

import UIKit

class SettingsViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    private let titleLBl = UILabel(frame: CGRect(x: 0, y: 0, width: SCREEN_SIZE.width, height: 60))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        navigationController?.setNavigationBarHidden(false, animated: false)
        
        let rightBarButtonItem = UIBarButtonItem.init(image: R.image.ic_close(), style: .done, target: self, action: #selector(closeAction))
        navigationItem.rightBarButtonItem = rightBarButtonItem
        NotificationCenter.default.addObserver(self,selector: #selector(changeLanguage), name: .languageChanged, object: nil)
    }
    
    @objc func closeAction() {
        dismiss(animated: true, completion: nil)
    }
    
    @objc func changeLanguage() {
        tableView.reloadData()
        titleLBl.text = "Settings".localized
    }

}

extension SettingsViewController {
    func configure() {
        view.backgroundColor = .mainColor
        
        configureTitle()
        
        tableView.backgroundColor = .mainColor
        tableView.separatorStyle = .none
        
        tableView.register(cellClass: GoPremiumTableCell.self)
        tableView.register(cellClass: SettingsPersonalTableCell.self)
        tableView.register(cellClass: RemindersTableCell.self)
        tableView.register(cellClass: SyncTableCell.self)
        tableView.register(cellClass: SettingsGeneralTableCell.self)
        
        tableView.dataSource = self
    }
    
    func configureTitle() {
        titleLBl.center = view.center
        titleLBl.text = "Settings".localized
        titleLBl.textAlignment = .center
        titleLBl.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        tableView.tableHeaderView = titleLBl
    }
}

extension SettingsViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return IS_Production ? 3 : 4
        
        #if TESTFLIGHT
        return 5
        #else
        return 4
        #endif
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.row {
        case 0:
            let cell = tableView.dequeueReusableCell(ofType: GoPremiumTableCell.self)
            cell.configure()
            cell.delegate = self
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(ofType: SettingsPersonalTableCell.self)
            cell.configure()
            cell.delegate = self
            return cell
        case 2:
            let cell = tableView.dequeueReusableCell(ofType: RemindersTableCell.self)
            cell.configure()
            return cell
        case 3:
            let cell = tableView.dequeueReusableCell(ofType: SettingsGeneralTableCell.self)
            cell.configure()
            return cell
        case 4: //develop
            let cell = tableView.dequeueReusableCell(ofType: SettingsPersonalTableCell.self)
            cell.configure()
            cell.devConfig()
            cell.delegate = self
            return cell
//            let cell = tableView.dequeueReusableCell(ofType: SyncTableCell.self)
//            cell.configure()
//            return cell
//        case 3:
//            let cell = tableView.dequeueReusableCell(ofType: SettingsGeneralTableCell.self)
//            cell.configure()
//            return cell
        default: return UITableViewCell()
        }
    }
}

// MARK: -
// MARK: - Delegates

extension SettingsViewController: SettingsPersonalDelegate {
    func openProfile() {
        let vc = ProfileInfoViewController.loadFromNib()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func openChangeLanguage(isLang: Bool) {
        if isLang {
            let vc = ChangeLanguageViewController.loadFromNib()
            navigationController?.pushViewController(vc, animated: true)
            return
        }
        
        
        openOnboard()
        // дэв инфа: нотификации, ud
        
//        let defs = UserDefaults.standard.dictionaryRepresentation()
//        var res = ""
//
//        for a in UserDefaultKeys.allCases {
//            res.append("\(a.key): \(UserDefaults.standard.get(key: a) ?? "")\n")
//        }
//
//        UNUserNotificationCenter.current().getPendingNotificationRequests { notifArr in
//            print("\n\n\n*****\nPENDING NOTIFICATIONS\n*****\n\n\n")
//            for n in notifArr {
//                print(n.identifier)
//                print(n.trigger)
//                res.append(n.identifier.description)
//                res.append(n.trigger?.description ?? "")
//                res.append("\n")
////                d[n.identifier] = n.trigger
//            }
//            res.append("\n\n\n\n\n")
//        }
//
//        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
//            if let p = DatabaseManager.shared.getInProgressTask() {
//                res.append(p.description)
//            } else {
//                res.append(DatabaseManager.shared.getLastCompletedTask()?.description ?? "")
//            }
//
//            UIPasteboard.general.string = res
//        }
        
    }
    
    func openOnboard() {
        let vc = OnboardingViewController.loadFromNib()
        let navig = UINavigationController(rootViewController: vc)
        vc.isNeedRC = false
        present(navig, animated: true, completion: nil)
    }
}


extension SettingsViewController: GoPremiumTableCellDelegate {
    func openPaywall() {
        AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["Go Premium": "Show"])
        let vc = PaywallViewController()
        vc.isSettings = true
        vc.modalPresentationStyle = .fullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true, completion: nil)
    }
}
