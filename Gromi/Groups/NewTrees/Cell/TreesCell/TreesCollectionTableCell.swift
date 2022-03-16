//
//  TreesCollectionTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 24.02.21.
//

import UIKit

class TreesCollectionTableCell: UITableViewCell {
    
    @IBOutlet weak var shadowView: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    
    @IBOutlet weak var mainViewHeightConstraint: NSLayoutConstraint!

    private var isFirst = true
    
    weak var delegate: NewTreesDelegate?
    
    var isCompleted = false
    var allTasks: [TaskModel] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        shadowView.configureShadow()
        isFirst = false
    }
    
    func set(isCompleted: Bool) {
        self.isCompleted = isCompleted
        allTasks = isCompleted ? DatabaseManager.shared.getAllCompletedTasks(): configureTaskArr()
        if isCompleted == false {
//            allTasks.removeAll(where: {$0.id == 1})
        }
        collectionView.reloadData()
        
        let height = collectionView.collectionViewLayout.collectionViewContentSize.height
        mainViewHeightConstraint.constant = height
        
        layoutIfNeeded()
    }
    
    func configureTaskArr() -> [TaskModel] {
        let completedTasks = DatabaseManager.shared.getAllCompletedTasks()
        var res: [TaskModel] = AllTasksArray
        
        for task in completedTasks {
            res.removeAll(where: {$0.id == task.id})
        }
        
        if res.isEmpty {res = AllTasksArray}
        
        if UserDefaults.standard.get(key: .isHavePalm) == nil {
            res.removeAll(where: {$0.id == 1000})
        } else {
            res.removeAll(where: {$0.id == 1000})
            let palm = AllTasksArray.first(where: {$0.id == 1000})!
            res.insert(palm, at: 0)
        }
        
        return res
    }
    
}

extension TreesCollectionTableCell {
    func configure() {
        selectionStyle = .none
        backgroundColor = .mainColor
        shadowView.baseConfig()
        
        configureCollection()
        collectionView.register(cellClass: TreeCollectionCell.self)
        collectionView.dataSource = self
        collectionView.delegate = self
    }
    
    func configureCollection() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 16
        layout.minimumInteritemSpacing = 16
        layout.sectionInset = UIEdgeInsets(top: 20, left: 11, bottom: 20, right: 11)
        layout.itemSize = CGSize(width: 96, height: 112)
        layout.scrollDirection = .vertical
        collectionView.collectionViewLayout = layout
        collectionView.baseConfig()
    }
}

extension TreesCollectionTableCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return allTasks.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: TreeCollectionCell.self, indexPath: indexPath)
        cell.set(model: allTasks[indexPath.row], isCompleted: isCompleted)
        return cell
    }
}

extension TreesCollectionTableCell: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let seeds = allTasks[indexPath.row].seedsReward()
        if seeds > 0 {
            let cell = collectionView.cellForItem(at: indexPath) as! TreeCollectionCell
            cell.collectSeeds()
            
            let model = allTasks[indexPath.row]
            DatabaseManager.shared.updateCollectDate(model: model)
            
            let currentSeeds = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
            UserDefaults.standard.save(value: currentSeeds + seeds, key: .seedsCount)
            let inDayValue = UserDefaults.standard.get(key: .seedsInDay) as? Int ?? 0
            UserDefaults.standard.save(value: inDayValue + seeds, key: .seedsInDay)
            NotificationCenter.default.post(name: .seedsUpdate, object: nil)
            return
        }
//        delegate?.openTreeDetails(model: data[indexPath.row])
        delegate?.openTreeDetails(model: allTasks[indexPath.row], isCompleted: isCompleted)
    }
}



