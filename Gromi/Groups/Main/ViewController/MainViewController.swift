//
//  MainViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

class MainViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
//        tabBarController?.hidesBottomBarWhenPushed = true
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableView.dataSource = self
    }
}

extension MainViewController {
    func configure() {
        title = "Mental activity"
        tabBarItem.title = "Main"
        view.backgroundColor = .mainColor
        
        tableView.register(cellClass: MainActivityTableCell.self)
        tableView.register(cellClass: MainCollectionTableCell.self)
        tableView.tableFooterView = UIView()
        
        tableView.backgroundColor = .mainColor
        tableView.separatorStyle = .none
        tableView.delegate = self
        
    }
}

// MARK: -
// MARK: - Collection

extension MainViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0 {
            let cell = tableView.dequeueReusableCell(ofType: MainActivityTableCell.self)
            cell.set()
            cell.delegate = self
            return cell
        }
        
        let cell = tableView.dequeueReusableCell(ofType: MainCollectionTableCell.self)
        cell.set(state: indexPath.row == 1 ? .affirmations : .breath)
        cell.delegate = self
        return cell
        
    }
}

extension MainViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
}

// MARK: -
// MARK: - Delegate

extension MainViewController: SeeAllDelegate {
    func seeAllAction() {
        let vc = AllAffirmationsViewController.loadFromNib()
        navigationController?.pushViewController(vc, animated: true)
    }
}


extension MainViewController: MainActivityDelegate {
    func openTasks() {
        let vc = ChangeAffirmationViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
}

