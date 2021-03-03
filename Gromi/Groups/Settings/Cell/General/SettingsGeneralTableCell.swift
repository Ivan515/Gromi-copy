//
//  SettingsGeneralTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 3.03.21.
//

import UIKit

class SettingsGeneralTableCell: UITableViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var topView: InfoView!
    @IBOutlet weak var midleView: InfoView!
    @IBOutlet weak var botView: InfoView!

    private var isFirst = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        mainView.configureShadow()
        isFirst = false
    }
    
}

extension SettingsGeneralTableCell {
    func configure() {
        selectionStyle = .none
        mainView.baseConfig()
        backgroundColor = .mainColor
        
        titleLbl.text = "General".localized
        
        topView.set(title: "Terms".localized, state: .action) {
            print("topview tap")
        }
        
        midleView.set(title: "Privacy", state: .action) {
            
        }
        
        botView.set(title: "Faq".localized, state: .action) {
            print("botview tap")
        }
        
        topView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        botView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
    }
}
