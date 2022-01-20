//
//  RegularityCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 14.01.22.
//

import UIKit

class RegularityCollectionCell: UICollectionViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var mainImg: UIImageView!
    @IBOutlet weak var botTextLbl: UILabel!
    @IBOutlet weak var botSelectedTextLbl: UILabel!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var botConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgCenterVerticalConstraint: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func setImg(model: AffirmationModel) {
        mainImg.image = model.bigImg
    }
}

extension RegularityCollectionCell {
    func configure() {
        backgroundColor = .mainColor
        
        titleLbl.configure(config: .viewControllerTitle)
        descrLbl.configure(config: .descr)
        botTextLbl.configure(config: .onboardDescr)
        
        titleLbl.text = "Onboard_regular_title".localized
        descrLbl.text = "Onboard_regular_descr".localized

        botTextLbl.text = "Onboard_regular_bot_text".localized

        botSelectedTextLbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        botSelectedTextLbl.text = "Onboard_regular_selected_bot_text".localized

        let gradient = getGradientLayer(bounds: botSelectedTextLbl.bounds)
        botSelectedTextLbl.textColor = gradientColor(bounds: botSelectedTextLbl.bounds, gradientLayer: gradient)
        
        topConstraint.constant = SCREEN_SIZE.height < 800 ? 61 : 98
        botConstraint.constant = SCREEN_SIZE.height < 800 ? 91 : 136
        
        imgCenterVerticalConstraint.constant =  SCREEN_SIZE.height < 800 ? 10 : 5

    }
}
