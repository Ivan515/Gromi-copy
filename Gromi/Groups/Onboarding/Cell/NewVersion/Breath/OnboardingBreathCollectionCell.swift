//
//  OnboardingBreathCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 13.01.22.
//

import UIKit

class OnboardingBreathCollectionCell: UICollectionViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var viewWithCircles: UIView!
    @IBOutlet weak var centerTextLbl: UILabel!
    @IBOutlet weak var botTextLbl: UILabel!
    @IBOutlet weak var botSelectedTextLbl: UILabel!
    
    @IBOutlet weak var animationView: OnboardBreathAnimationView!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var botConstraint: NSLayoutConstraint!
    
    private var texts = ["Motivation1", "Motivation2", "Motivation3", "Motivation4", "Motivation5", "Motivation6"]
    var i = 0
    
    var timer: Timer?

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
        
        timer = Timer.scheduledTimer(timeInterval: 3, target: self, selector: #selector(changeText), userInfo: nil, repeats: true)
        
    }
    
    @objc func changeText() {
        let w = texts[i].localized
        centerTextLbl.fadeTransition(1)
        centerTextLbl.text = w
        i += 1
        if i == 6 { i = 0 }
    }

}

extension OnboardingBreathCollectionCell {
    func configure() {
        backgroundColor = .mainColor
        
        titleLbl.configure(config: .viewControllerTitle)
        titleLbl.font = UIFont.systemFont(ofSize: 42, weight: .bold)
        titleLbl.text = "Gromi"
        descrLbl.configure(config: .descr)
        botTextLbl.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        botTextLbl.textColor = UIColor().hex("7987A2")
        botTextLbl.numberOfLines = 0
        
        centerTextLbl.numberOfLines = 0
        centerTextLbl.textAlignment = .center
        centerTextLbl.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        centerTextLbl.fadeTransition(1)
        centerTextLbl.text = texts[i].localized
        i += 1
        
        viewWithCircles.backgroundColor = .clear
        
        descrLbl.text = "Onboard_Breath_desr".localized
        botTextLbl.text = "Onboard_Breath_botText".localized
        
        
        botSelectedTextLbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        botSelectedTextLbl.text = "Onboard_Breath_botText_selected".localized
        
        let gradient = getGradientLayer(bounds: botSelectedTextLbl.bounds)
        botSelectedTextLbl.textColor = gradientColor(bounds: botSelectedTextLbl.bounds, gradientLayer: gradient)
//        Onboard_Breath_botText
//        Onboard_Breath_botText_selected
        let m = BreathBaseModel(name: "Activation", oneSetRepeats: 60, oneSetDuration: 720, image: R.image.breathActivation()!,
                                soundFileName: "Activation",
                                   actionsArr: [
                                    .init(duration: 3, name: "Inhale", state: .inhale, xPositionOnDescription: 0), //-0.05
                                      .init(duration: 3, name: "Exhale", state: .exhale, xPositionOnDescription: 0)])
        animationView.configure()
        animationView.startAnimate(model: m)
        
        topConstraint.constant = SCREEN_SIZE.height < 800 ? 69 : 98
        botConstraint.constant = SCREEN_SIZE.height < 800 ? 91 : 136
    }
}


extension UIView {
    func fadeTransition(_ duration:CFTimeInterval) {
        let animation = CATransition()
        animation.timingFunction = CAMediaTimingFunction(name:
            CAMediaTimingFunctionName.easeInEaseOut)
        animation.type = CATransitionType.fade
        animation.duration = duration
        layer.add(animation, forKey: CATransitionType.fade.rawValue)
    }
    
    func getGradientLayer(bounds : CGRect) -> CAGradientLayer{
        let gradient = CAGradientLayer()
        gradient.frame = bounds
        //order of gradient colors
        gradient.colors = [UIColor().hex("09BDD6").cgColor,UIColor().hex("1D68D9").cgColor]
        // start and end points
        gradient.startPoint = CGPoint(x: 0.0, y: 0.25)
        gradient.endPoint = CGPoint(x: 0, y: 1)
        return gradient
    }
    
    func gradientColor(bounds:CGRect, gradientLayer:CAGradientLayer) -> UIColor? {
        UIGraphicsBeginImageContext(gradientLayer.bounds.size)
        gradientLayer.render(in: UIGraphicsGetCurrentContext()!)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return UIColor(patternImage: image!)
    }
}
