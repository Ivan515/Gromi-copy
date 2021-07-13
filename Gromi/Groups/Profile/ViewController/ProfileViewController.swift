//
//  ProfileViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 22.02.21.
//

import UIKit

class ProfileViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var seedsNameLbl: UILabel!
    
    var data = [TaskModel]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tabBarController?.setTabBar(hidden: false)
        navigationController?.setNavigationBarHidden(true, animated: false)
        data = DatabaseManager.shared.getAllCompletedTasks()
        tableView.reloadData()
    }
    
    @objc func changeLanguage() {
        seedsNameLbl.text = "Seeds".localized.lowercased()
        tableView.reloadData()
        tabBarController?.localizeTabBar()
    }
    
    
    @IBAction func settingsAction(_ sender: Any) {
        let vc = SettingsViewController.loadFromNib()
        let navig = UINavigationController(rootViewController: vc)
        navig.modalPresentationStyle = .overFullScreen
        navig.modalTransitionStyle = .coverVertical
        present(navig, animated: true, completion: nil)
    }
    
}

extension ProfileViewController {
    func configure() {
        view.backgroundColor = .mainColor
        tabBarItem.title = "Profile".localized
 
        seedsNameLbl.text = "Seeds".localized.lowercased()
        
        tableView.backgroundColor = .mainColor
        tableView.separatorStyle = .none
        tableView.register(cellClass: NewTreesTableCell.self)
        tableView.register(cellClass: YourTableCell.self)
        tableView.dataSource = self
    }
}


extension ProfileViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.row {
        case 0:
            let cell = tableView.dequeueReusableCell(ofType: NewTreesTableCell.self)
            cell.configure()
            cell.set()
            cell.delegate = self
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(ofType: YourTableCell.self)
            cell.set(data: data)
            cell.configure()
            cell.delegate = self
            return cell
        default: return UITableViewCell()
        }
        
    }
}

extension ProfileViewController: NewTreesDelegate {
    func seeAllAction(isCompleted: Bool) {
        let vc = NewTreesViewController.loadFromNib()
        vc.isCompleted = isCompleted
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func openTreeDetails(model: TaskModel) {
        let vc = TaskDetailsViewController.loadFromNib()
        vc.set(model: model)
        navigationController?.pushViewController(vc, animated: true)
    }
}
