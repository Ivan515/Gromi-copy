//
//  YourTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 23.02.21.
//

import UIKit

class YourTableCell: UITableViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var mainColorView: UIView!
    @IBOutlet weak var emptyLbl: UILabel!
    @IBOutlet weak var seeAllBtn: UIButton!
    @IBOutlet weak var seeAllLbl: UILabel!
    @IBOutlet weak var seeAllView: UIView!
    
    @IBOutlet weak var mainViewHeightConstraint: NSLayoutConstraint!
    
    private var isFirst = true
    
    weak var delegate: NewTreesDelegate?
    
    var data: [TaskModel]!

    override func awakeFromNib() {
        super.awakeFromNib()
//        configure()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        mainView.configureSmallShadow(blackOpacity: 0.7)
        isFirst = false
    }
    
    func set(data: [TaskModel]) {
        self.data = data.reversed()
        collectionView.reloadData()
        titleLbl.text = "Your_trees".localized
        seeAllLbl.text = "See_all".localized
        seeAllView.isHidden = data.count <= 3
    }
    
    @IBAction func seeAllAction(_ sender: Any) {
        delegate?.seeAllAction(isCompleted: true)
    }
    
}

extension YourTableCell {
    func configure() {
//        mainViewHeightConstraint.constant = 354
        emptyLbl.text = "No_grown_tree".localized
        emptyLbl.isHidden = !data.isEmpty
        
        if collectionView.dataSource != nil {
            collectionView.reloadData()
            
            var height = collectionView.collectionViewLayout.collectionViewContentSize.height + 53
            if height < 354 {
                height = SCREEN_SIZE.height * 0.42
            }
            mainViewHeightConstraint.constant = height
            
            return
        }
        selectionStyle = .none
        mainView.baseConfig()
        mainColorView.baseConfig()
        backgroundColor = .mainColor
        
//        titleLbl.text = "Your_trees".localized

        configureLayout()
        collectionView.register(cellClass: TreeCollectionCell.self)
        collectionView.dataSource = self
        collectionView.delegate = self
        
//        seeAllLbl.text = "See_all".localized
        
        var height = collectionView.collectionViewLayout.collectionViewContentSize.height + 53
        if height < 354 {
            height = SCREEN_SIZE.height * 0.42
        }

        mainViewHeightConstraint.constant = height
        
        emptyLbl.configure(config: .viewControllerTitle)
        emptyLbl.textColor = #colorLiteral(red: 0.4650049806, green: 0.5415430069, blue: 0.6530135274, alpha: 1)
    }

    private func configureLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 16
        layout.minimumInteritemSpacing = 16
        layout.sectionInset = UIEdgeInsets(top: 0, left: 11, bottom: 20, right: 11)
        layout.itemSize = CGSize(width: 96, height: 112)
        layout.scrollDirection = .vertical
        collectionView.collectionViewLayout = layout
        collectionView.backgroundColor = .clear
        collectionView.isScrollEnabled = false
    }
}

extension YourTableCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return data.count > 6 ? 6 : data.count
        return data.count
    }
 
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: TreeCollectionCell.self, indexPath: indexPath)
        let mySetIndex = data.index(data.startIndex, offsetBy: indexPath.row)
        cell.set(model: data[mySetIndex], isCompleted: true)
        return cell
    }
}

extension YourTableCell: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        let appDel = UIApplication.shared.delegate as? AppDelegate
//        appDel?.notificationCenter.getPendingNotificationRequests(completionHandler: { notifArr in
//            for notif in notifArr {
//                print(notif)
//            }
//        })
        
        var seeds = data[indexPath.row].seedsReward()
        if seeds > 0 {
            
            if let p = UserDefaults.standard.get(key: .premium) as? Bool, p {
                seeds = Int(Double(seeds) * 1.5)
            }
            collectSeeds(indexPath: indexPath, seeds: seeds)
            return
        }
        delegate?.openTreeDetails(model: data[indexPath.row], isCompleted: true)
    }
    
    func collectSeeds(indexPath: IndexPath, seeds: Int) {
        let cell = collectionView.cellForItem(at: indexPath) as! TreeCollectionCell
        cell.collectSeeds { end in
            let model = self.data[indexPath.row]
            DatabaseManager.shared.updateCollectDate(model: model)
            
            let currentSeeds = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
            let newValue = currentSeeds + seeds
            UserDefaults.standard.save(value: currentSeeds + seeds, key: .seedsCount)
            let inDayValue = UserDefaults.standard.get(key: .seedsInDay) as? Int ?? 0
            UserDefaults.standard.save(value: inDayValue + seeds, key: .seedsInDay)
            NotificationCenter.default.post(name: .seedsUpdate, object: nil)
            
            AnalyticsManager.shared.logEvent(name: "Collect seeds", properties: ["Collect" : 1]) //Analytycs#
            AnalyticsManager.shared.logEvent(name: "Collect seeds", properties: ["Collect": "\(currentSeeds)-\(newValue)"]) //Analytycs#
        
            TaskManager.shared.updateSeedCollectionReminder(model: model)
        }
    }
    
    func collectAll(completion: @escaping () -> ()) {
        let cells = collectionView.visibleCells
        for (index, cell) in cells.enumerated() {
            let c = cell as! TreeCollectionCell
            if c.isHaveReward {
                c.collectSeeds { isEnd in
//                    if index == cells.count - 1 {
                        completion()
//                    }
                }
            }
        }
    }
    
    
}


