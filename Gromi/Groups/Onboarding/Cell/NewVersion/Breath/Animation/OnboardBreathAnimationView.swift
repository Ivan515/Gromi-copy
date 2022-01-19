//
//  OnboardBreathAnimationView.swift
//  Gromi
//
//  Created by Ivan Apet on 18.01.22.
//

import UIKit

class OnboardBreathAnimationView: BaseNibView {

    @IBOutlet weak var bigView: UIView!
    @IBOutlet weak var smallView: UIView!
    
    var inhaleDuration = 1
    var exhaleDuration = 1
    var holdDuration = 1
    
    var repeatTimer: Timer?
    
    override func awakeFromNib() {
        super.awakeFromNib()
//        configure()
    }
    
}

extension OnboardBreathAnimationView {
    func configure() {
        backgroundColor = .clear
    
        
        smallView.backgroundColor = .clear
        smallView.makeRound()
        smallView.addBorderGradient(startColor: UIColor().hex("09BDD6"), endColor: UIColor().hex("1D68D9"),
                                    lineWidth: 2, startPoint: CGPoint.topCenter, endPoint: CGPoint.bottomCenter)
        
        bigView.makeRound()
        bigView.backgroundColor = .clear
        bigView.makeDasshedBorder()
        
    }
    
    func startAnimate(model: BreathBaseModel) {
        for m in model.actionsArr {
            switch m.state {
            case .exhale: exhaleDuration = m.duration
            case .inhale: inhaleDuration = m.duration
            case .hold: holdDuration = m.duration
            }
        }
        ieAnimation()
                    repeatTimer = Timer.scheduledTimer(timeInterval: TimeInterval(model.getOneSetActionsDuration()), target: self, selector: #selector(ieAnimation), userInfo: nil, repeats: true)
//        switch model.actionsArr.count {
//        case 2:
//            ieAnimation()
//            repeatTimer = Timer.scheduledTimer(timeInterval: TimeInterval(model.getOneSetActionsDuration()), target: self, selector: #selector(ieAnimation), userInfo: nil, repeats: true)
//        case 3:
//            iheAnimation()
//            repeatTimer = Timer.scheduledTimer(timeInterval: TimeInterval(model.getOneSetActionsDuration()), target: self, selector: #selector(iheAnimation), userInfo: nil, repeats: true)
//        case 4:
//            ihehAnimation()
//            repeatTimer = Timer.scheduledTimer(timeInterval: TimeInterval(model.getOneSetActionsDuration()), target: self, selector: #selector(ihehAnimation), userInfo: nil, repeats: true)
//        default: break
//        }
    }
    
    func stopAnimate() {
        repeatTimer?.invalidate()
        repeatTimer = nil
    }
}


extension OnboardBreathAnimationView {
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

extension OnboardBreathAnimationView {
    func inhale(completion: @escaping(() -> ())) {
        var t = CGAffineTransform.identity
        t = t.scaledBy(x: 1.7, y: 1.7)
        UIView.animate(withDuration: TimeInterval(self.inhaleDuration)) {
            self.bigView.transform = CGAffineTransform.identity.scaledBy(x: 1.2, y: 1.2)
            self.smallView.transform = t
        } completion: { (_) in
            completion()
        }
    }
    
    func exhale(completion: @escaping(() -> ()) ) {
        var t = CGAffineTransform.identity
        t = t.scaledBy(x: 1, y: 1)
        UIView.animate(withDuration: TimeInterval(exhaleDuration)) {
            self.bigView.transform = t
            self.smallView.transform = t
        } completion: { (_) in
            completion()
        }
    }
    
    func hold(isInhale: Bool, completion: @escaping(() -> ())) {
        
//        grayView.isHidden = true
//        let pulse = CASpringAnimation(keyPath: "transform.scale")
//        pulse.duration = 2
//        pulse.fromValue = 1
//        pulse.toValue = 1.01
//        pulse.autoreverses = true
//        pulse.repeatCount = .infinity
//        pulse.initialVelocity = 1
//        pulse.damping = 0.5
//
//        if isInhale {
//            bigGrayView.isHidden = false
//            bigGrayView.layer.add(pulse, forKey: "pulse")
//        } else {
//            smallGrayView.isHidden = false
//            smallGrayView.layer.add(pulse, forKey: "pulse")
//        }
//
//        DispatchQueue.main.asyncAfter(deadline: .now() + TimeInterval(holdDuration) - 0.3) {
//            UIView.animate(withDuration: 0.3) {
//                if isInhale {
//                    self.bigGrayView.layer.removeAnimation(forKey: "pulse")
//                    self.bigGrayView.transform = CGAffineTransform(scaleX: 1, y: 1)
//                } else {
//                    self.smallGrayView.layer.removeAnimation(forKey: "pulse")
//                    self.smallGrayView.transform = CGAffineTransform(scaleX: 1, y: 1)
//                }
//            } completion: { (_) in
//                self.smallGrayView.isHidden = true
//                self.bigGrayView.isHidden = true
//                self.grayView.isHidden = false
//                completion()
//            }
//        }
        
        
    }
}


extension CALayer {
    func addGradienBorder(colors:[UIColor],width:CGFloat = 1) {
        let gradientLayer = CAGradientLayer()
        
        gradientLayer.frame = CGRect(origin: .zero, size: self.bounds.size)
        
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)
        gradientLayer.colors = colors.map({$0.cgColor})
        
        let shapeLayer = CAShapeLayer()
        shapeLayer.lineWidth = width
        shapeLayer.path = UIBezierPath(rect: self.bounds).cgPath
        shapeLayer.fillColor = nil
        shapeLayer.strokeColor = UIColor.black.cgColor
        gradientLayer.mask = shapeLayer
        
//        self.addSublayer(gradientLayer)
        self.insertSublayer(gradientLayer, at: 0)
    }
    
}


extension CGPoint {
    static let topLeft = CGPoint(x: 0, y: 0)
    static let topCenter = CGPoint(x: 0.5, y: 0)
    static let topRight = CGPoint(x: 1, y: 0)
    static let centerLeft = CGPoint(x: 0, y: 0.5)
    static let center = CGPoint(x: 0.5, y: 0.5)
    static let centerRight = CGPoint(x: 1, y: 0.5)
    static let bottomLeft = CGPoint(x: 0, y: 1.0)
    static let bottomCenter = CGPoint(x: 0.5, y: 1.0)
    static let bottomRight = CGPoint(x: 1, y: 1)
}


