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
    @IBOutlet weak var versionLbl: UILabel!

    private var isFirst = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        mainView.configureSmallShadow()
        isFirst = false
    }
    
}

extension SettingsGeneralTableCell {
    func configure() {
        selectionStyle = .none
        mainView.baseConfig()
        backgroundColor = .mainColor
        
        titleLbl.text = "General".localized
        
        topView.set(title: "Terms".localized, state: .action) { isOn in
            let lang = UserDefaults.standard.get(key: .appLanguage) as? String ?? "en"
            let url = GET_DOCS_URL(type: .terms, lang: lang)
            UIApplication.shared.open(url)
        }
        
        midleView.set(title: "Privacy".localized, state: .action) { isOn in
            let lang = UserDefaults.standard.get(key: .appLanguage) as? String ?? "en"
            let url = GET_DOCS_URL(type: .privacy, lang: lang)
            UIApplication.shared.open(url)
        }
        
        botView.set(title: "Faq".localized, state: .action) { isOn in
            print("botview tap")
        }
        
        topView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
//        botView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
        midleView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
        
        botView.isHidden = true
//        let buildInfo =
        versionLbl.text = BUILD_INFO()
    }
}
