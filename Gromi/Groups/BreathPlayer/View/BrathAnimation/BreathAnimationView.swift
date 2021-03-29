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
    
    @IBOutlet weak var smallGrayView: UIView!
    @IBOutlet weak var bigGrayView: UIView!
    
    @IBOutlet weak var blueInsideView: UIView!
    
    @IBOutlet weak var topInsideConstraint: NSLayoutConstraint!
    @IBOutlet weak var leadingInsideConstraint: NSLayoutConstraint!
    
    var inhaleDuration = 1
    var exhaleDuration = 1
    var holdDuration = 1
    
    var repeatTimer: Timer?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(startWidth: CGFloat) {
        widthConstraint.constant = startWidth
        blueView.layoutIfNeeded()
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

extension BreathAnimationView {
    func configure() {
        backgroundColor = .mainColor
        
        blueView.makeRound()
//        blueView.backgroundColor = .clear
//        blueView.layer.borderWidth = 1
//        blueView.layer.borderColor = UIColor.breathColor.cgColor
        blueView.backgroundColor = .breathColor
        blueView.clipsToBounds = true
        
        blueInsideView.makeRound()
        blueInsideView.backgroundColor = .mainColor
        
        grayView.makeRound()
        grayView.backgroundColor = .clear
        grayView.makeDasshedBorder()
        
        bigGrayView.makeRound()
        bigGrayView.backgroundColor = .clear
        bigGrayView.makeDasshedBorder()
        bigGrayView.isHidden = true
        
        smallGrayView.makeRound()
        smallGrayView.backgroundColor = .clear
        smallGrayView.makeDasshedBorder()
        smallGrayView.isHidden = true
    }
}

extension BreathAnimationView {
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

extension BreathAnimationView {
//    func zoomInOutAnimation() {
//        zoomIn()
//    }
//
//    func zoomIn() {
//        UIView.animate(withDuration: 3) {
//            self.blueView.transform = CGAffineTransform(scaleX: 2.5, y: 2.5)
//            self.grayView.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
//        } completion: { (_) in
//            self.zoomOut()
//        }
//    }
//
//    func zoomOut() {
//        UIView.animate(withDuration: 3) {
//            self.blueView.transform = CGAffineTransform(scaleX: 1, y: 1)
//            self.grayView.transform = CGAffineTransform(scaleX: 1, y: 1)
//        } completion: { (_) in
//            self.zoomIn()
//        }
//    }
    
    func inhale(completion: @escaping(() -> ())) {
        UIView.animate(withDuration: TimeInterval(self.inhaleDuration)) {
            self.blueView.transform = CGAffineTransform(scaleX: 2.5, y: 2.5)
            self.grayView.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
            self.topInsideConstraint.constant = 1.2
            self.leadingInsideConstraint.constant = 1.2
            self.blueInsideView.makeRound()
            self.blueView.layoutIfNeeded()
        } completion: { (_) in
            completion()
        }
    }
    
    func exhale(completion: @escaping(() -> ()) ) {
        var t = CGAffineTransform.identity
        t = t.scaledBy(x: 1, y: 1)
        UIView.animate(withDuration: TimeInterval(exhaleDuration)) {
            self.blueView.transform = CGAffineTransform(scaleX: 0.4, y: 0.4)
            self.grayView.transform = t//CGAffineTransform(scaleX: 1, y: 1)
            self.topInsideConstraint.constant = 2
            self.leadingInsideConstraint.constant = 2
            self.blueInsideView.makeRound()
            self.blueView.layoutIfNeeded()
        } completion: { (_) in
            completion()
        }
    }
    
    func hold(isInhale: Bool, completion: @escaping(() -> ())) {
        
        grayView.isHidden = true
        let pulse = CASpringAnimation(keyPath: "transform.scale")
        pulse.duration = 2
        pulse.fromValue = 1
        pulse.toValue = 1.01
        pulse.autoreverses = true
        pulse.repeatCount = .infinity
        pulse.initialVelocity = 1
        pulse.damping = 0.5
        
        if isInhale {
            bigGrayView.isHidden = false
            bigGrayView.layer.add(pulse, forKey: "pulse")
        } else {
            smallGrayView.isHidden = false
            smallGrayView.layer.add(pulse, forKey: "pulse")
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + TimeInterval(holdDuration) - 0.3) {
            UIView.animate(withDuration: 0.3) {
                if isInhale {
                    self.bigGrayView.layer.removeAnimation(forKey: "pulse")
                    self.bigGrayView.transform = CGAffineTransform(scaleX: 1, y: 1)
                } else {
                    self.smallGrayView.layer.removeAnimation(forKey: "pulse")
                    self.smallGrayView.transform = CGAffineTransform(scaleX: 1, y: 1)
                }
            } completion: { (_) in
                self.smallGrayView.isHidden = true
                self.bigGrayView.isHidden = true
                self.grayView.isHidden = false
                completion()
            }
        }
        
        
    }
}



extension NSLayoutConstraint {
    func setMultiplier(multiplier:CGFloat) -> NSLayoutConstraint {
        NSLayoutConstraint.deactivate([self])

        let newConstraint = NSLayoutConstraint(
            item: firstItem,
            attribute: firstAttribute,
            relatedBy: relation,
            toItem: secondItem,
            attribute: secondAttribute,
            multiplier: multiplier,
            constant: constant)

        newConstraint.priority = priority
        newConstraint.shouldBeArchived = self.shouldBeArchived
        newConstraint.identifier = self.identifier

        NSLayoutConstraint.activate([newConstraint])
        return newConstraint
    }
}
