//
//  FocusAnimation.swift
//  Gromi
//
//  Created by Ivan Apet on 11.04.22.
//

import UIKit

class FocusAnimation: BaseNibView {

    @IBOutlet weak var bigView: UIView!
    @IBOutlet weak var smallView: UIView!
    
    @IBOutlet weak var bigViewHeight: NSLayoutConstraint!
    @IBOutlet weak var smallViewHeight: NSLayoutConstraint!
    
    var inhaleDuration = 1
    var exhaleDuration = 1
    var holdDuration = 1
    
    var repeatTimer: Timer?

    override func awakeFromNib() {
        super.awakeFromNib()
//        bigViewHeight.constant = 93
//        smallViewHeight.constant = 56
        configure()
        
    }
    
    func set(startWidth: CGFloat) {
//        widthConstraint.constant = startWidth
//        blueView.layoutIfNeeded()
    }
    
    func startAnimate(model: BreathBaseModel) {
        for m in model.actionsArr {
            switch m.state {
            case .exhale: exhaleDuration = m.duration
            case .inhale: inhaleDuration = m.duration
            case .hold: holdDuration = m.duration
            }
        }
        
        switch model.actionsArr.count {
        case 2:
            ieAnimation()
            repeatTimer = Timer.scheduledTimer(timeInterval: TimeInterval(model.getOneSetActionsDuration()), target: self, selector: #selector(ieAnimation), userInfo: nil, repeats: true)
        case 3:
            iheAnimation()
            repeatTimer = Timer.scheduledTimer(timeInterval: TimeInterval(model.getOneSetActionsDuration()), target: self, selector: #selector(iheAnimation), userInfo: nil, repeats: true)
        case 4:
            ihehAnimation()
            repeatTimer = Timer.scheduledTimer(timeInterval: TimeInterval(model.getOneSetActionsDuration()), target: self, selector: #selector(ihehAnimation), userInfo: nil, repeats: true)
        default: break
        }
    }
    
    func stopAnimate() {
        repeatTimer?.invalidate()
        repeatTimer = nil
    }
    
}

extension FocusAnimation {
    func configure() {
        smallView.makeRound()
        smallView.backgroundColor = .breathColor
        smallView.clipsToBounds = true
        
        //        blueInsideView.makeRound()
        //        blueInsideView.backgroundColor = .mainColor
        
        bigView.makeRound()
        bigView.backgroundColor = .clear
        bigView.makeDasshedBorder()
    }
}

extension FocusAnimation {
    @objc func iheAnimation() {
        inhale {
            self.hold(isInhale: true) {
                self.exhale {
                    
                }
            }
        }
    }
    
    @objc func ieAnimation() {
        inhale {
            self.exhale {
                
            }
        }
    }
    
    @objc func ihehAnimation() {
        inhale {
            self.hold(isInhale: true) {
                self.exhale {
                    self.hold(isInhale: false) {
                        
                    }
                }
            }
        }
    }
}

// MARK: -
// MARK: - Animation

extension FocusAnimation {
    func inhale(completion: @escaping(() -> ())) {
        var t = CGAffineTransform.identity
        t = t.scaledBy(x: 2, y: 2)
        UIView.animate(withDuration: TimeInterval(self.inhaleDuration)) {
            self.smallView.transform = t
            self.bigView.transform = t
//            self.topInsideConstraint.constant = 1.2
//            self.leadingInsideConstraint.constant = 1.2
//            self.blueInsideView.makeRound()
//            self.blueView.layoutIfNeeded()
        } completion: { (_) in
            completion()
        }
    }
    
    func exhale(completion: @escaping(() -> ()) ) {
        var t = CGAffineTransform.identity
        t = t.scaledBy(x: 1, y: 1)
        UIView.animate(withDuration: TimeInterval(exhaleDuration)) {
            self.smallView.transform = t
            self.bigView.transform = t//CGAffineTransform(scaleX: 1, y: 1)
//            self.topInsideConstraint.constant = 2
//            self.leadingInsideConstraint.constant = 2
//            self.blueInsideView.makeRound()
//            self.blueView.layoutIfNeeded()
        } completion: { (_) in
            completion()
        }
    }
    
    func hold(isInhale: Bool, completion: @escaping(() -> ())) {
        
//        grayView.isHidden = true
        let pulse = CASpringAnimation(keyPath: "transform.scale")
        pulse.duration = 2
        pulse.fromValue = 1
        pulse.toValue = 1.01
        pulse.autoreverses = true
        pulse.repeatCount = .infinity
        pulse.initialVelocity = 1
        pulse.damping = 0.5
        
        if isInhale {
//            bigGrayView.isHidden = false
//            bigGrayView.layer.add(pulse, forKey: "pulse")
        } else {
//            smallGrayView.isHidden = false
//            smallGrayView.layer.add(pulse, forKey: "pulse")
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + TimeInterval(holdDuration) - 0.3) {
            UIView.animate(withDuration: 0.3) {
                if isInhale {
//                    self.bigGrayView.layer.removeAnimation(forKey: "pulse")
//                    self.bigGrayView.transform = CGAffineTransform(scaleX: 1, y: 1)
                } else {
//                    self.smallGrayView.layer.removeAnimation(forKey: "pulse")
//                    self.smallGrayView.transform = CGAffineTransform(scaleX: 1, y: 1)
                }
            } completion: { (_) in
//                self.smallGrayView.isHidden = true
//                self.bigGrayView.isHidden = true
//                self.grayView.isHidden = false
                completion()
            }
        }
        
        
    }
}
