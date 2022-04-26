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
        
        let isNotifEnabled = UserDefaults.standard.get(key: .pushIsEnabled) as? Bool ?? false
        
        topView.set(title: "Notifications".localized, state: .sswitch, switchIsOn: isNotifEnabled) { isOn in
            UserDefaults.standard.save(value: isOn, key: .pushIsEnabled)
            self.configurePush(isOn: isOn)
        }
        
        topView.makeCorners()
    }
    
    func configurePush(isOn: Bool) {
        if isOn {
            guard let model = DatabaseManager.shared.getInProgressTask() else {return}
            let textD = PushType.deadReminder.makeLocalizedText(model: model)
            // пуш на засыхание
            if let d = model.getDeadDate() {
                appDel.configureLocalNotifications(type: .deadReminder, date: d, repeats: false, title: textD.title, text: textD.text)
            }
            return
        }
        appDel.removeAllNotifications()
    }
}
