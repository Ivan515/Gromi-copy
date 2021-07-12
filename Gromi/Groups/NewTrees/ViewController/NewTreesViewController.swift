//
//  NewTreesViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 24.02.21.
//

import UIKit

class NewTreesViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        navigationController?.setNavigationBarHidden(false, animated: false)

        tabBarController?.setTabBar(hidden: true)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if isMovingFromParent {
            tabBarController?.setTabBar(hidden: false)
        }
    }
}

extension NewTreesViewController {
    func configure() {
        title = "New_trees".localized
        
        view.backgroundColor = .mainColor
        tableView.backgroundColor = .mainColor
        tableView.separatorStyle = .none
        tableView.register(cellClass: TreesInfoTableCell.self)
        tableView.register(cellClass: TreesCollectionTableCell.self)
        tableView.dataSource = self
    }
}

// MARK: -
// MARK: - TableView

extension NewTreesViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.row {
        case 0:
            let cell = tableView.dequeueReusableCell(ofType: TreesInfoTableCell.self)
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(ofType: TreesCollectionTableCell.self)
            cell.delegate = self
            return cell
        default: return UITableViewCell()
        }
    }
}



extension NewTreesViewController: NewTreesDelegate {
    func openTreeDetails(model: TaskModel) {
        let vc = TaskDetailsViewController.loadFromNib()
        vc.set(model: model)
        navigationController?.pushViewController(vc, animated: true)
    }
}
