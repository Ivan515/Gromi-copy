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
        if let action = theClosure {
            action(actionSwitch.isOn)
        }
    }
    
    func set(title: String, state: State, switchIsOn: Bool = false, theClosure: @escaping ((_ isOn: Bool) -> Void)) {
        titleLbl.text = title
        self.theClosure = theClosure
        actionSwitch.isHidden = state != .sswitch
        actionBtn.isHidden = state == .sswitch
        iconImg.isHidden = state == .sswitch
        actionSwitch.isOn = switchIsOn
    }
    
}

extension InfoView {
    func configure() {
        iconImg.tintColor = UIColor().hex("7987A2").withAlphaComponent(0.7)
        backgroundColor = .mainColor
    }
}
