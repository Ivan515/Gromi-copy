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
        mainView.configureShadow()
        isFirst = false
    }
    
    func set(data: [TaskModel]) {
        self.data = data
    }
    
    @IBAction func seeAllAction(_ sender: Any) {
        delegate?.seeAllAction(isCompleted: true)
    }
    
}

extension YourTableCell {
    func configure() {
//        mainViewHeightConstraint.constant = 354
        if collectionView.dataSource != nil {
            collectionView.reloadData()
            return
        }
        selectionStyle = .none
        mainView.baseConfig()
        mainColorView.baseConfig()
        backgroundColor = .mainColor
        
        titleLbl.text = "Your_trees".localized

        configureLayout()
        collectionView.register(cellClass: TreeCollectionCell.self)
        collectionView.dataSource = self
        collectionView.delegate = self
        
        seeAllLbl.text = "See_all".localized
        
        var height = collectionView.collectionViewLayout.collectionViewContentSize.height + 53
        if height < 354 {
            height = SCREEN_SIZE.height * 0.42
            print(height)
        }

//        mainViewHeightConstraint.constant = collectionView.collectionViewLayout.collectionViewContentSize.height + 53
        mainViewHeightConstraint.constant = height
        
        emptyLbl.configure(config: .viewControllerTitle)
        emptyLbl.textColor = #colorLiteral(red: 0.4650049806, green: 0.5415430069, blue: 0.6530135274, alpha: 1)
        
        emptyLbl.text = "No_grown_tree".localized
        emptyLbl.isHidden = !data.isEmpty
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
        return data.count > 6 ? 6 : data.count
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
        let seeds = data[indexPath.row].seedsReward()
        if seeds > 0 {
            collectSeeds(indexPath: indexPath, seeds: seeds)
            return
        }
        delegate?.openTreeDetails(model: data[indexPath.row], isCompleted: true)
    }
    
    func collectSeeds(indexPath: IndexPath, seeds: Int) {
        let cell = collectionView.cellForItem(at: indexPath) as! TreeCollectionCell
        cell.collectSeeds()
        
        let model = data[indexPath.row]
        DatabaseManager.shared.updateCollectDate(model: model)
        
        let currentSeeds = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        UserDefaults.standard.save(value: currentSeeds + seeds, key: .seedsCount)
        NotificationCenter.default.post(name: .seedsUpdate, object: nil)
        
        // проверка первого дерева (обновлять дату пуша нужно только у 1го дерева)
        if let firstCompletedDate = UserDefaults.standard.get(key: .firstCompletedTreeDate) as? Date,
           firstCompletedDate.minutes(from: model.completeDate ?? Date()) == 0 {
            checkPushNotificationReminder()
        }
    }
    
    func checkPushNotificationReminder() {
        let date = Date()
        let notificationDate = Calendar.current.date(byAdding: .hour, value: 24, to: date)!
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        appDelegate.configureLocalNotifications(type: .seedsCollection, date: notificationDate)
        UserDefaults.standard.save(value: date, key: .seedsCollectionPushDate)
    }
}

extension Date {
    /// Returns the amount of years from another date
    func years(from date: Date) -> Int {
        return Calendar.current.dateComponents([.year], from: date, to: self).year ?? 0
    }
    /// Returns the amount of months from another date
    func months(from date: Date) -> Int {
        return Calendar.current.dateComponents([.month], from: date, to: self).month ?? 0
    }
    /// Returns the amount of weeks from another date
    func weeks(from date: Date) -> Int {
        return Calendar.current.dateComponents([.weekOfMonth], from: date, to: self).weekOfMonth ?? 0
    }
    /// Returns the amount of days from another date
    func days(from date: Date) -> Int {
        return Calendar.current.dateComponents([.day], from: date, to: self).day ?? 0
    }
    /// Returns the amount of hours from another date
    func hours(from date: Date) -> Int {
        return Calendar.current.dateComponents([.hour], from: date, to: self).hour ?? 0
    }
    /// Returns the amount of minutes from another date
    func minutes(from date: Date) -> Int {
        return Calendar.current.dateComponents([.minute], from: date, to: self).minute ?? 0
    }
    /// Returns the amount of seconds from another date
    func seconds(from date: Date) -> Int {
        return Calendar.current.dateComponents([.second], from: date, to: self).second ?? 0
    }
    /// Returns the a custom time interval description from another date
    func offset(from date: Date) -> String {
        if years(from: date)   > 0 { return "\(years(from: date))y"   }
        if months(from: date)  > 0 { return "\(months(from: date))M"  }
        if weeks(from: date)   > 0 { return "\(weeks(from: date))w"   }
        if days(from: date)    > 0 { return "\(days(from: date))d"    }
        if hours(from: date)   > 0 { return "\(hours(from: date))h"   }
        if minutes(from: date) > 0 { return "\(minutes(from: date))m" }
        if seconds(from: date) > 0 { return "\(seconds(from: date))s" }
        return ""
    }
}
