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
        let appDel = UIApplication.shared.delegate as! AppDelegate
        appDel.requestAuthForLocalNotifications { isOn in
            DispatchQueue.main.async {
                self.switchView.isOn = isOn
                UserDefaults.standard.save(value: isOn, key: .pushIsEnabled)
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
