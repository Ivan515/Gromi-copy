//
//  SettingsPersonalTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 3.03.21.
//

import UIKit

protocol SettingsPersonalDelegate: class {
    func openProfile()
    func openChangeLanguage()
}

class SettingsPersonalTableCell: UITableViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var topInfoView: InfoView!
    @IBOutlet weak var botInfoView: InfoView!
    
    private var isFirst = true
    
    weak var delegate: SettingsPersonalDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        mainView.configureSmallShadow()
        isFirst = false
    }
    
}

extension SettingsPersonalTableCell {
    func configure() {
        selectionStyle = .none
        mainView.baseConfig()
        backgroundColor = .mainColor
        
        titleLbl.text = "Personal".localized
        
        topInfoView.set(title: "Account".localized, state: .action) { isOn in
            self.delegate?.openProfile()
        }
        
        botInfoView.set(title: "Change_language".localized, state: .action) { isOn in
            self.delegate?.openChangeLanguage()
        }
        
//        topInfoView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
//        botInfoView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
        botInfoView.makeCorners()
        
        topInfoView.isHidden = true
    }
}
