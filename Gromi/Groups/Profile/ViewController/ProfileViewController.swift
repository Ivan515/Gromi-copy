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
    @IBOutlet weak var seedsCountLbl: UILabel!
    @IBOutlet weak var collectAllView: UIView!
    @IBOutlet weak var collectAllBtn: UIButton!
    
    var completedTasks = [TaskModel]()
    
    var isHaveNewTree = true
    
    var allSeeds = 0
    
    private var isCollectInProgress = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        NotificationCenter.default.addObserver(self, selector: #selector(seedsUpdate), name: .seedsUpdate, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(changeLanguage), name: .languageChanged, object: nil)
        
        let animation: CATransition = CATransition()
        animation.duration = 1.0
        animation.type = CATransitionType.fade
        animation.timingFunction = CAMediaTimingFunction(name: CAMediaTimingFunctionName.easeInEaseOut)
        seedsCountLbl.layer.add(animation, forKey: "changeTextTransition")
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        UIApplication.shared.applicationIconBadgeNumber = 0
        tabBarController?.setTabBar(hidden: false)
        navigationController?.setNavigationBarHidden(true, animated: false)
        checkSeedsForCollection()
        
        isHaveNewTree = checkNewTree()
        tableView.reloadData()
        
        let seedsCount = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
//        seedsCountLbl.text = "\(seedsCount)"
        if let aLabel = seedsCountLbl, seedsCountLbl.text != "\(seedsCount)" {
            aLabel.pushTransition(0.4) // Invoke before changing content
            aLabel.text = "\(seedsCount)"
        }
        
        let completed = DatabaseManager.shared.getAllCompletedTasks()
        if UserDefaults.standard.get(key: .profileOverlayShowed) == nil, completed.count > 0 {
            openOverlay(mode: .seeds)
            UserDefaults.standard.save(value: true, key: .profileOverlayShowed)
        }
        
        if completedTasks.count > 6, isHaveNewTree {
            tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 40, right: 0)
        }
    }
    
    func checkSeedsForCollection() {
        completedTasks = DatabaseManager.shared.getAllCompletedTasks()
        allSeeds = 0
        for m in completedTasks {
            allSeeds += m.seedsReward()
        }
        collectAllView.isHidden = allSeeds == 0
    }
    
    func reload() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.checkSeedsForCollection()
            self.tableView.reloadData()
        }
    }
    
    @objc func changeLanguage() {
        tabBarItem.title = "Profile".localized
        tableView.reloadData()
        seedsNameLbl.text = "Your_Seeds".localized
        tableView.reloadData()
//        tabBarController?.localizeTabBar()
    }
    
    @objc func seedsUpdate() {
        let seedsCount = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
//        seedsCountLbl.text = "\(seedsCount)"
        if let aLabel = seedsCountLbl, seedsCountLbl.text != "\(seedsCount)" {
            aLabel.pushTransition(0.4) // Invoke before changing content
            aLabel.text = "\(seedsCount)"
        }
        checkSeedsForCollection()
    }

    
    @IBAction func settingsAction(_ sender: Any) {
        let vc = SettingsViewController.loadFromNib()
        let navig = UINavigationController(rootViewController: vc)
        navig.modalPresentationStyle = .overFullScreen
        navig.modalTransitionStyle = .coverVertical
        present(navig, animated: true, completion: nil)
    }
    
    @IBAction func collectAllAction(_ sender: Any) {
        if isCollectInProgress {return}
        collectAll()
        isCollectInProgress = true
    }
    
    func collectAll() {
        let index = isHaveNewTree ? IndexPath(item: 1, section: 0) : IndexPath(item: 0, section: 0)
        let tbc = tableView.cellForRow(at: index) as! YourTableCell
        tbc.collectAll {
            let vc = CollectAllViewController()
            vc.allSeeds = self.allSeeds
            vc.modalTransitionStyle = .crossDissolve
            vc.modalPresentationStyle = .overFullScreen
            self.present(vc, animated: true) {
                self.collectFunc()
                self.isCollectInProgress = false
            }
        }
        
     }
    
    func collectFunc() {
        let seedsBeforeCollect = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        for model in completedTasks {
            var reward = model.seedsReward()
            let isPrem = UserDefaults.standard.get(key: .premium) as? Bool ?? false
            reward = isPrem ? Int(Double(reward) * 1.5) : reward
            let currentSeeds = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0

            UserDefaults.standard.save(value: currentSeeds + reward, key: .seedsCount)
            let inDayValue = UserDefaults.standard.get(key: .seedsInDay) as? Int ?? 0
            UserDefaults.standard.save(value: inDayValue + reward, key: .seedsInDay)
            DatabaseManager.shared.updateCollectDate(model: model)
        }
        let seedsAffterCollect = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        AnalyticsManager.shared.logEvent(name: "Collect seeds", properties: ["Collect" : 1]) //Analytycs#
        AnalyticsManager.shared.logEvent(name: "Collect seeds", properties: ["Collect" : "All"]) //Analytycs#
        AnalyticsManager.shared.logEvent(name: "Collect seeds", properties: ["Collect": "\(seedsBeforeCollect)-\(seedsAffterCollect)"]) //Analytycs#

        TaskManager.shared.updateSeedCollectionReminder(model: (completedTasks.last ?? AllTasksArray.first)!)
        NotificationCenter.default.post(name: .seedsUpdate, object: nil)

        tableView.reloadData()
        collectAllView.isHidden = true
        allSeeds = 0
    }
    
}

extension ProfileViewController {
    func configure() {
        view.backgroundColor = .mainColor
        tabBarItem.title = "Profile".localized
 
        isHaveNewTree = checkNewTree()
        
        seedsNameLbl.text = "Your_Seeds".localized
        
        tableView.backgroundColor = .mainColor
        tableView.separatorStyle = .none
        tableView.register(cellClass: NewTreesTableCell.self)
        tableView.register(cellClass: YourTableCell.self)
        tableView.dataSource = self
        
        collectAllView.baseConfig()
        collectAllView.layer.cornerRadius = 15
        collectAllView.backgroundColor = UIColor("34C759")
        
    
        collectAllBtn.titleLabel?.font = UIFont.systemFont(ofSize: 15, weight: .bold)
        collectAllBtn.setTitleColor(.white, for: .normal)
        collectAllBtn.setTitle("CollectAll".localized, for: .normal)
    }
}


extension ProfileViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return isHaveNewTree ? 2 : 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.row {
        case 0:
            if isHaveNewTree {
                let cell = tableView.dequeueReusableCell(ofType: NewTreesTableCell.self)
                cell.configure()
                cell.set(arr: newTaskArr())
                cell.delegate = self
                return cell
            }
            let cell = tableView.dequeueReusableCell(ofType: YourTableCell.self)
            cell.set(data: completedTasks)
            cell.configure()
            cell.delegate = self
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(ofType: YourTableCell.self)
            cell.set(data: completedTasks)
            cell.configure()
            cell.delegate = self
            return cell
        default: return UITableViewCell()
        }
    }
    
    func checkNewTree() -> Bool {
        return newTaskArr().count > 0
    }
    
    func newTaskArr() -> [TaskModel] {
        let completedTasks = DatabaseManager.shared.getAllCompletedTasks()
        var r = AllTasksArray
        
        for task in completedTasks {
            r.removeAll(where: {$0.id == task.id})
        }
        
        if UserDefaults.standard.get(key: .isHavePalm) == nil {
            r.removeAll(where: {$0.id == 1000})
        } else {
            r.removeAll(where: {$0.id == 1000})
            let palm = AllTasksArray.first(where: {$0.id == 1000})!
            r.insert(palm, at: 0)
        }
        return r
        
    }
}

extension ProfileViewController: NewTreesDelegate {
    func seeAllAction(isCompleted: Bool) {
        let vc = NewTreesViewController.loadFromNib()
        vc.isCompleted = isCompleted
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func openTreeDetails(model: TaskModel, isCompleted: Bool) {
        let vc = TaskDetailsViewController.loadFromNib()
        let m = AllTasksArray.first(where: {$0.id == model.id}) ?? model
        vc.set(model: m)
        vc.isCompleted = isCompleted
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension ProfileViewController {
    func openOverlay(mode: ProfileOverlayViewController.Mode) {
        let vc = ProfileOverlayViewController.loadFromNib()
        vc.delegate = self
        vc.setMode(mode: mode)
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
        disableAllTabbarItems()
    }
}

extension ProfileViewController: ProfileOverlayDelegate {
    func seedCollection() {
        let tc = tableView.cellForRow(at: [0,1]) as! YourTableCell
        tc.collectSeeds(indexPath: [0,0], seeds: completedTasks.first?.seedsRewardCount ?? 0)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.7) {
            self.openOverlay(mode: .newTree)
        }
    }
    
    func openTask() {
        let m = AllTasksArray.first(where: {$0.id == 2}) ?? TaskModel()
        openTreeDetails(model: m, isCompleted: false)
        enableTabbarItems()
    }
}

