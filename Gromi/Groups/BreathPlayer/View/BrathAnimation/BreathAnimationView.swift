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
//        zoomInOutAnimation()
    }

    func startAnimate(model: BreathBaseModel) {
        for m in model.actionsArr {
            switch m.state {
            case .exhale: exhaleDuration = m.duration
            case .inhale: inhaleDuration = m.duration
            case .hold: holdDuration = m.duration
            }
        }
//        self.inhaleDuration = inhaleDuration
//        self.exhaleDuration = exhaleDuration

        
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
        } completion: { (_) in
//            self.exhale()
            completion()
        }
    }
    
    func exhale(completion: @escaping(() -> ())) {
        var t = CGAffineTransform.identity
        t = t.scaledBy(x: 1, y: 1)
        
        UIView.animate(withDuration: TimeInterval(exhaleDuration)) {
            self.blueView.transform = CGAffineTransform(scaleX: 1, y: 1)
            self.grayView.transform = t//CGAffineTransform(scaleX: 1, y: 1)
        } completion: { (_) in
//            self.inhale()
            completion()
        }
    }
    
//    func hold(completion: @escaping(((Bool)) -> Void?)) {
    func hold(isInhale: Bool, completion: @escaping(() -> ())) {
        var t = CGAffineTransform.identity
        t = t.rotated(by: 360)
        t = t.scaledBy(x: 1.2, y: 1.2)
        UIView.animate(withDuration: TimeInterval(holdDuration)) {
            self.grayView.transform = t//CGAffineTransform(rotationAngle: 360)//CGFloat((180.0 * Double.pi) / 180.0))
        } completion: { (_) in
            self.grayView.frame = self.grayView.frame
            completion()
        }
    }
}

