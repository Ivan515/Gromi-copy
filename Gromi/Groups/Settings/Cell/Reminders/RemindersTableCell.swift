//
//  RemindersTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 3.03.21.
//

import UIKit

class RemindersTableCell: UITableViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var topView: InfoView!
    @IBOutlet weak var botView: InfoView!

    private var isFirst = true
    private let appDel = UIApplication.shared.delegate as! AppDelegate
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        mainView.configureSmallShadow()
        isFirst = false
    }
    
}

extension RemindersTableCell {
    func configure() {
        selectionStyle = .none
        mainView.baseConfig()
        backgroundColor = .mainColor
        
        titleLbl.text = "Reminders".localized
        
//        let isPushEnabled = UserDefaults.standard.get(key: .pushIsEnabled) as? Bool ?? false
        let isTreeReminder = UserDefaults.standard.get(key: .treeReminderPushIsOn) as? Bool ?? false
        let isSeedsReminder = UserDefaults.standard.get(key: .seedsReminderPushIsOn) as? Bool ?? false
        
        topView.set(title: "Tree_reminders".localized, state: .sswitch, switchIsOn: isTreeReminder) { isOn in
            UserDefaults.standard.save(value: isOn, key: .treeReminderPushIsOn)
            self.configurePush(type: .treeReminders, isOn: isOn)
        }
        
        botView.set(title: "Seed_collection".localized, state: .sswitch, switchIsOn: isSeedsReminder) { isOn in
            UserDefaults.standard.save(value: isOn, key: .seedsReminderPushIsOn)
            self.configurePush(type: .seedsCollection, isOn: isOn)
        }
        
        topView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        botView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
        
        
    }
    
    func configurePush(type: PushType, isOn: Bool) {
        if isOn {
            switch type {
            case .seedsCollection:
                let firstCompletedTask = DatabaseManager.shared.getFirstCompletedTask()
                let date = Calendar.current.date(byAdding: .minute, value: PUSH_SEEDS_COLLECTION_TIME_LAG, to: firstCompletedTask?.lastCollectDate ?? Date()) ?? Date()
//                appDel.configureLocalNotifications(type: .seedsCollection, date: date, repeats: false)
                let text = PushType.seedsCollection.makeLocalizedText(model: (firstCompletedTask ?? AllTasksArray.first!))
//                UserDefaults.standard.save(value: text.title, key: .seedCollectionPushTitle1)
                appDel.configureLocalNotifications(type: .seedsCollection, date: date, repeats: false, title: text.title,  text: text.text)
            default: break
            }
            return
        }
        appDel.removePendingNotification(type: type)
    }
}
