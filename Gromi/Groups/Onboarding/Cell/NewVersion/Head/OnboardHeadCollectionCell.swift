//
//  OnboardHeadCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 17.01.22.
//

import UIKit

class OnboardHeadCollectionCell: UICollectionViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var mainImg: UIImageView!
    @IBOutlet weak var botTextLbl: UILabel!
    @IBOutlet weak var botSelectedTextLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

}

extension OnboardHeadCollectionCell {
    func configure() {
        backgroundColor = .mainColor
        
        titleLbl.configure(config: .viewControllerTitle)
        titleLbl.text = "Onboard_head_title".localized
        botTextLbl.configure(config: .onboardDescr)
        botTextLbl.text = "Onboard_head_botText".localized
        
        
        botSelectedTextLbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        botSelectedTextLbl.text = "Onboard_head_selected_text".localized
        
        let gradient = getGradientLayer(bounds: botSelectedTextLbl.bounds)
        botSelectedTextLbl.textColor = gradientColor(bounds: botSelectedTextLbl.bounds, gradientLayer: gradient)
    }
}
