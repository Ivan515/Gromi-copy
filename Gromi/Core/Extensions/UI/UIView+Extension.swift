//
//  UIView+Extension.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

extension UIView {
    func makeCorners(radius: CGFloat = 8) {
        layer.cornerRadius = radius
        clipsToBounds = true
    }
    
    func makeRound() {
        layer.cornerRadius = frame.height/2
    }
    
    func shake() {
        let animation = CAKeyframeAnimation(keyPath: "transform.translation.x")
        animation.timingFunction = CAMediaTimingFunction(name: CAMediaTimingFunctionName.linear)
        animation.duration = 1
        animation.values = [-20.0, 20.0, -15.0, 15.0, -10.0, 10.0, -5.0, 5.0, 0.0, 0.0 ]
        layer.add(animation, forKey: "shake")
    }
    
    func baseConfig(isRound: Bool = false) {
        layer.cornerRadius = isRound ? frame.height/2 : 8
        layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        layer.borderWidth = 1
        
        backgroundColor = .mainColor
    }
    
    func makeSmallShadowOnBottom(shadowColor: UIColor) {
        layer.masksToBounds = false
        layer.shadowColor = shadowColor.cgColor
        layer.shadowOpacity = 1.0
        layer.shadowOffset = CGSize(width: 0, height: 1)
        layer.shadowRadius = 3
    }
}

// MARK: -
// MARK: - Nibs

extension UIView {
    func instantiateFromNib(_ nibName: String) -> UIView? {
        let nib = UINib(nibName: nibName, bundle: nil)
        return nib.instantiate(withOwner: self, options: nil).first as? UIView
    }
    
    static func instantiateFromNib<T: UIView>() -> T? {
        let nib = UINib(nibName: "\(self)", bundle: nil)
        return nib.instantiate(withOwner: nil, options: nil).first as? T
    }
    
    static func fromNib() -> Self? {
        return instantiateFromNib()
    }
}

extension UIView {
    func configureShadow() {
        let shadowPathBlack = UIBezierPath()
        shadowPathBlack.move(to: CGPoint(x: -2, y: frame.height + 2))
        shadowPathBlack.addLine(to: CGPoint(x: frame.width + 2, y: -2))
        shadowPathBlack.addLine(to: CGPoint(x: frame.width + 2, y: frame.height + 2))
        shadowPathBlack.addLine(to: CGPoint(x: -2, y: frame.height + 2))
        
        
        let firstLayer = CALayer()
        firstLayer.frame = CGRect(x: 0, y: 0, width: frame.width, height: frame.height)
        firstLayer.shadowPath = shadowPathBlack.cgPath
        firstLayer.shadowRadius = 3
        firstLayer.shadowOffset = .zero
        firstLayer.shadowOpacity = 1
        firstLayer.shadowColor = UIColor.darkShadowColor.cgColor
        
        
        layer.insertSublayer(firstLayer, at: 0)
        
        let shadowPathWhite = UIBezierPath()
        shadowPathWhite.move(to: CGPoint(x: -2, y: frame.height + 2))
        shadowPathWhite.addLine(to: CGPoint(x: -2, y: -2))
        shadowPathWhite.addLine(to: CGPoint(x: frame.width + 2, y: -2))
        shadowPathWhite.addLine(to: CGPoint(x: -2, y: frame.height + 2))
        
        let secLayer = CALayer()
        secLayer.frame = CGRect(x: 0, y: 0, width: frame.width, height: frame.height)
        secLayer.shadowPath = shadowPathWhite.cgPath
        secLayer.shadowRadius = 3
        secLayer.shadowOffset = .zero
        secLayer.shadowOpacity = 1
        secLayer.shadowColor = UIColor.white.withAlphaComponent(0.9).cgColor
        
        
        layer.insertSublayer(secLayer, at: 1)
        
//        layer.cornerRadius = 8
    }
    
}

