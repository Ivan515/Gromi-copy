//
//  MainActivityTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 12.02.21.
//

import UIKit

class MainActivityTableCell: UITableViewCell {
    
    @IBOutlet weak var mainBackView: UIView!
    @IBOutlet weak var backViewWithAnimation: UIView!
    @IBOutlet weak var backAffirmationsView: UIView!
    @IBOutlet weak var backBreathView: UIView!
    @IBOutlet weak var viewForAnimation: UIView!
    
    @IBOutlet weak var affirmationsLbl: UILabel!
    @IBOutlet weak var breathLbl: UILabel!
    
    private var isFirst = true
    
    override func awakeFromNib() {
        super.awakeFromNib()

        mainBackView.makeSmallShadowOnBottom(shadowColor: UIColor().hex("8A9BBD").withAlphaComponent(0.38))
        
        
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        configure()
        isFirst = false
    }
   
    
}

extension MainActivityTableCell {
    func configure() {
        mainBackView.backgroundColor = .mainColor
        selectionStyle = .none
        
        backViewWithAnimation.baseConfig(isRound: true)
        backViewWithAnimation.makeSmallShadowOnBottom(shadowColor: UIColor.darkShadowColor)
//        backViewWithAnimation.configureShadow()
//        backViewWithAnimation.clipsToBounds = true
        
//        backAffirmationsView.baseConfig(isRound: true)
        backBreathView.baseConfig(isRound: true)
        
        viewForAnimation.baseConfig(isRound: true)
        
        viewForAnimation.backgroundColor = .mainColor
        
//        backAffirmationsView.configureShadow()
//        backBreathView.configureShadow()
//        backAffirmationsView.aa()
        backAffirmationsView.baseConfig(isRound: true)
        backAffirmationsView.makeSmallShadowOnBottom(shadowColor: UIColor.darkShadowColor)
        
        backBreathView.baseConfig(isRound: true)
        backBreathView.makeSmallShadowOnBottom(shadowColor: UIColor.darkShadowColor)
        
        affirmationsLbl.textColor = .textMainColor
        breathLbl.textColor = .textMainColor
        affirmationsLbl.text = "Affirmations".localized
        breathLbl.text = "Breath".localized
    }
}

