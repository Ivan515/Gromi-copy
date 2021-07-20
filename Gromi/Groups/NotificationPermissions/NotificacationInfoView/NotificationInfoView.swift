//
//  NotificationInfoView.swift
//  Gromi
//
//  Created by Ivan Apet on 23.03.21.
//

import UIKit

class NotificationInfoView: BaseNibView {
    
    enum Mode {
        case treeReminders
        case seedsCollection
        
        var title: String {
            switch self {
            case .seedsCollection: return "Seed_collection".localized
            case .treeReminders: return "Tree_reminders".localized
            }
        }
        
        var udKey: UserDefaultKeys {
            switch self {
            case .seedsCollection: return .seedsReminderPushIsOn
            case .treeReminders: return .treeReminderPushIsOn
            }
        }
    }
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var switchView: UISwitch!
    
    var mode: Mode!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configre()
    }
    
    @IBAction func switchAction(_ sender: Any) {
        
    }
    
    @IBAction func tapOnSwitchAction(_ sender: Any) {
//        UserDefaults.standard.get(key: .push)
        let appDel = UIApplication.shared.delegate as! AppDelegate
        appDel.requestAuthForLocalNotifications { isOn in
            DispatchQueue.main.async {
                self.switchView.isOn = isOn
                UserDefaults.standard.save(value: isOn, key: .pushIsEnabled)
                UserDefaults.standard.save(value: self.switchView.isOn, key: self.mode.udKey)
            }
        }
    }
    
    func set(mode: Mode) {
        self.mode = mode
        titleLbl.text = mode.title
    }

}

extension NotificationInfoView {
    func configre() {
        backgroundColor = .mainColor
        makeCorners()
        switchView.isOn = false
    }
}
