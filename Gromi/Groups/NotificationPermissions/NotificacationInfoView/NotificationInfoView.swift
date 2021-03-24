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
            case .seedsCollection: return "Tree_reminders".localized
            case .treeReminders: return "Seed_collection".localized
            }
        }
    }
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var switchView: UISwitch!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configre()
    }
    
    @IBAction func switchAction(_ sender: Any) {
        
    }
    
    func set(mode: Mode) {
        titleLbl.text = mode.title
    }

}

extension NotificationInfoView {
    func configre() {
        backgroundColor = .mainColor
        makeCorners()
    }
}
