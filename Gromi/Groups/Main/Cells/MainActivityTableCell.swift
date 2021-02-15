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
    
    override func awakeFromNib() {
        super.awakeFromNib()

        mainBackView.makeSmallShadowOnBottom(shadowColor: UIColor().hex("8A9BBD").withAlphaComponent(0.38))
    }
    
    override func draw(_ rect: CGRect) {
        configure()
    }
   
    
}

extension MainActivityTableCell {
    func configure() {
        mainBackView.backgroundColor = .mainColor
        selectionStyle = .none
        
        backViewWithAnimation.baseConfig(isRound: true)
        backViewWithAnimation.configureShadow()
        backViewWithAnimation.clipsToBounds = true
        
        backAffirmationsView.baseConfig(isRound: true)
        backBreathView.baseConfig(isRound: true)
        
        viewForAnimation.baseConfig(isRound: true)
        
        viewForAnimation.backgroundColor = .mainColor
        
        backAffirmationsView.configureShadow()
        backBreathView.configureShadow()
    }
}

