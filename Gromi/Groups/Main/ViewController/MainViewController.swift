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
        NotificationCenter.default.addObserver(self,selector: #selector(changeLanguage), name: .languageChanged, object: nil)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableView.dataSource = self
    }
    
    @objc func changeLanguage() {
        title = "Mental_activity".localized
        tableView.reloadData()
    }
    
}

extension MainViewController {
    
    
    func configure() {
        title = "Mental_activity".localized
        tabBarItem.title = "Main".localized
        view.backgroundColor = .mainColor
        
//        openOnboard()
//        openToolTips()
//        openCongratulations()
        openPermissions()
        
        configureCounter()
        
        tableView.register(cellClass: MainActivityTableCell.self)
        tableView.register(cellClass: MainCollectionTableCell.self)
        tableView.tableFooterView = UIView()
        
        tableView.backgroundColor = .mainColor
        tableView.separatorStyle = .none
        tableView.delegate = self
    }
    
    func configureCounter() {
        let viewFN = UIView(frame: CGRect(x: 0, y: 0, width: 73,height: 35))
        viewFN.backgroundColor = .clear
        let button1 = UIButton(frame: viewFN.frame)
        let img = UIImageView(image: R.image.counterView())
//        button1.addTarget(self, action: #selector(self.didTapOnRightButton), forControlEvents: UIControlEvents.TouchUpInside)
        let counterLbl = UILabel(frame: CGRect(x: 0, y: 0, width: viewFN.frame.width - 24, height: viewFN.frame.height ))
        counterLbl.textColor = .textMainColor
        counterLbl.font = UIFont.systemFont(ofSize: 15, weight: .bold)
        counterLbl.textAlignment = .right
        counterLbl.text = "5"
        
        viewFN.addSubview(img)
        viewFN.addSubview(counterLbl)
        
        let rightBarButton = UIBarButtonItem(customView: viewFN)
        navigationItem.rightBarButtonItem = rightBarButton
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
            cell.configureTexts()
            return cell
        }
        
        let cell = tableView.dequeueReusableCell(ofType: MainCollectionTableCell.self)
        cell.set(state: indexPath.row == 1 ? .affirmations : .breath)
        cell.delegate = self
        cell.configure()
        return cell
        
    }
}

extension MainViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
}

// MARK: -
// MARK: - Delegate

extension MainViewController: CollectionDelegate {
    func seeAllAction(state: ContentState) {
        let vc = state == .affirmations ? AllAffirmationsViewController() : AllBreathViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func playAffirmation(model: AffirmationModel) {
        let vc = AffirmationPlayerViewController.loadFromNib()
        vc.set(model: model)
        let navig = UINavigationController(rootViewController: vc)
        navig.modalPresentationStyle = .overFullScreen
        navig.modalTransitionStyle = .coverVertical
        present(navig, animated: true, completion: nil)
    }
    
    func openBreathing(model: BreathBaseModel) {
        let vc = BreathViewController.loadFromNib()
        vc.model = model
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
}


extension MainViewController: MainActivityDelegate {
    func openTasks() {
        let vc = ChangeAffirmationViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
    
    func openTaskDetails() {
        let vc = TaskViewController.loadFromNib()
//        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
}

// MARK: -
// MARK: - Router

extension MainViewController {
    func openOnboard() {
        let vc = OnboardingViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: false, completion: nil)
    }
    
    func openToolTips() {
        let vc = ToolTipViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true, completion: nil)
    }
    
    func openCongratulations() {
        let vc = CongratulationsViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true, completion: nil)
    }
    
    func openPermissions() {
        let vc = NotificationsPermissionViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true, completion: nil)
    }
}



extension Notification.Name {
    static let languageChanged = Notification.Name("languageChanged")
}
 
