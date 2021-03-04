//
//  SettingsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 3.03.21.
//

import UIKit

class SettingsViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        navigationController?.setNavigationBarHidden(false, animated: false)
        
        let rightBarButtonItem = UIBarButtonItem.init(image: R.image.ic_close(), style: .done, target: self, action: #selector(closeAction))
        navigationItem.rightBarButtonItem = rightBarButtonItem
    }
    
    @objc func closeAction() {
        dismiss(animated: true, completion: nil)
    }

}

extension SettingsViewController {
    func configure() {
        view.backgroundColor = .mainColor
        tableView.backgroundColor = .mainColor
        tableView.separatorStyle = .none
        
        tableView.register(cellClass: SettingsPersonalTableCell.self)
        tableView.register(cellClass: RemindersTableCell.self)
        tableView.register(cellClass: SettingsGeneralTableCell.self)
        
        let lbl = UILabel(frame: CGRect(x: 0, y: 0, width: SCREEN_SIZE.width, height: 100))
        lbl.center = view.center
        lbl.text = "Settings".localized
        lbl.textAlignment = .center
        lbl.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        tableView.tableHeaderView = lbl
        
        tableView.dataSource = self
    }
}

extension SettingsViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.row {
        case 0:
            let cell = tableView.dequeueReusableCell(ofType: SettingsPersonalTableCell.self)
            cell.delegate = self
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(ofType: RemindersTableCell.self)
            return cell
        case 2:
            let cell = tableView.dequeueReusableCell(ofType: SettingsGeneralTableCell.self)
            return cell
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
    
    func openChangeLanguage() {
        let vc = ChangeLanguageViewController.loadFromNib()
        navigationController?.pushViewController(vc, animated: true)
    }
}
