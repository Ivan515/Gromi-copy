//
//  InfoView.swift
//  Gromi
//
//  Created by Ivan Apet on 3.03.21.
//

import UIKit

class InfoView: BaseNibView {
    
    enum State {
        case action
        case sswitch
    }
    

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var iconImg: UIImageView!
    @IBOutlet weak var actionBtn: UIButton!
    @IBOutlet weak var actionSwitch: UISwitch!
    
    var theClosure: ((_ isOn: Bool) -> Void)?
    
    var state: State = .action
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    @IBAction func action(_ sender: Any) {
        if let action = theClosure {
            action(true)
        }
    }
    
    @IBAction func switchChanged(_ sender: Any) {
//        if let action = theClosure {
//            action(actionSwitch.isOn)
//        }
        openPushSettings()
    }
    
    func set(title: String, state: State, switchIsOn: Bool = false, theClosure: @escaping ((_ isOn: Bool) -> Void)) {
        titleLbl.text = title
        self.theClosure = theClosure
        actionSwitch.isHidden = state != .sswitch
        actionBtn.isHidden = state == .sswitch
        iconImg.isHidden = state == .sswitch
        actionSwitch.isOn = switchIsOn
    }
    
    
    func openPushSettings() {
        let isPushEnabled = UserDefaults.standard.get(key: .pushIsEnabled) as? Bool ?? false
        if isPushEnabled == true {
            if let action = theClosure {
                action(actionSwitch.isOn)
            }
            return
        }
        
        guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
            return
        }
        
        UNUserNotificationCenter.current().getNotificationSettings { (settings) in
            if settings.authorizationStatus == UNAuthorizationStatus.authorized {
                UserDefaults.standard.save(value: true, key: .pushIsEnabled)
                if let action = self.theClosure {
                    DispatchQueue.main.async {
                        action(self.actionSwitch.isOn)
                    }
                }
                return
            }
            if UIApplication.shared.canOpenURL(settingsUrl) {
                DispatchQueue.main.async {
                    self.actionSwitch.isOn = false
                    UIApplication.shared.open(settingsUrl, completionHandler: { (success) in
                        print("Settings opened: \(success)") // Prints
                    })
                }
            }
        }
    }
    
}

extension InfoView {
    func configure() {
        iconImg.tintColor = UIColor().hex("7987A2").withAlphaComponent(0.7)
        backgroundColor = .mainColor
    }
}
