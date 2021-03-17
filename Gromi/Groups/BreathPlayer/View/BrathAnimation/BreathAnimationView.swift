//
//  BreathAnimationView.swift
//  Gromi
//
//  Created by Ivan Apet on 10.03.21.
//

import UIKit

class BreathAnimationView: BaseNibView {

    @IBOutlet weak var blueView: UIView!
    @IBOutlet weak var widthConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var grayView: UIView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(startWidth: CGFloat) {
        widthConstraint.constant = startWidth
        blueView.layoutIfNeeded()
        zoomInOutAnimation()
    }

}

extension BreathAnimationView {
    func configure() {
        backgroundColor = .mainColor
        
        blueView.makeRound()
        blueView.backgroundColor = .clear
        blueView.layer.borderWidth = 1
        blueView.layer.borderColor = UIColor.breathColor.cgColor
        
        grayView.makeRound()
        grayView.backgroundColor = .clear
        grayView.makeDasshedBorder()
    }
}

extension BreathAnimationView {
    func zoomInOutAnimation() {
        zoomIn()
    }
    
    func zoomIn() {
        UIView.animate(withDuration: 3) {
            self.blueView.transform = CGAffineTransform(scaleX: 2.5, y: 2.5)
            self.grayView.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        } completion: { (_) in
            self.zoomOut()
        }
    }
    
    func zoomOut() {
        UIView.animate(withDuration: 3) {
            self.blueView.transform = CGAffineTransform(scaleX: 1, y: 1)
            self.grayView.transform = CGAffineTransform(scaleX: 1, y: 1)
        } completion: { (_) in
            self.zoomIn()
        }
    }
}

