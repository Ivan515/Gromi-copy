//
//  TreeOfferView.swift
//  Gromi
//
//  Created by Ivan Apet on 21.02.22.
//

import UIKit

protocol OfferMainViewDelegate: AnyObject {
    func openOffer()
}

class TreeOfferView: BaseNibView {
    
    @IBOutlet weak var viewWithText: UIView!
    @IBOutlet weak var textLbl: UILabel!
    
    weak var delegate: OfferMainViewDelegate?
    
    private var timer: Timer?
    private var minutes: Int!

    override func awakeFromNib() {
        super.awakeFromNib()
        NotificationCenter.default.addObserver(self, selector: #selector(timerAction), name: .updateOfferTime, object: nil)
        configure()
        
        if let min = UserDefaults.standard.get(key: .palmOfferMinutes) as? Int, min > 0 {
            minutes = min
            timer = Timer.scheduledTimer(timeInterval: 60.0, target: self, selector: #selector(timerAction), userInfo: nil, repeats: true)
            timerAction()
            return
        }
        //remove this view
    }
    
    @IBAction func offerAction(_ sender: Any) {
        delegate?.openOffer()
    }
    
    @objc func timerAction() {
        minutes = UserDefaults.standard.get(key: .palmOfferMinutes) as? Int ?? 0
        minutes -= 1
        if minutes <= 0 {
            remove()
            return
        }
        UserDefaults.standard.save(value: minutes ?? 0, key: .palmOfferMinutes)
        var str = ""
        let time = minutes.convertMinsToDaysHours()
        if time.hours == 0, time.days == 0 {
            let ttime = minutes.convertMinsTo()
            str = "HH:mm".localized(arguments: ["\(ttime.hours)", "\(ttime.minutes)"])
        } else {
            str = "DD:hh".localized(arguments: ["\(time.days)", "\(time.hours)"])
        }
        textLbl.text = str
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    func remove(isBuy: Bool = false) {
        stopTimer()
        NotificationCenter.default.removeObserver(self)
#if TESTFLIGHT
        // вьюшка в тф версии пропадает только после покупки
        if isBuy {
            removeFromSuperview()
        }
#else
        removeFromSuperview()
#endif
    }
    
}

extension TreeOfferView {
    func configure() {
        if let a = UserDefaults.standard.get(key: .isHavePalm) as? Bool, a {
            remove(isBuy: true)
            return
        }
        
        textLbl.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        textLbl.textColor = .white
        textLbl.text = ""
        
        viewWithText.layoutIfNeeded()
        
        viewWithText.layer.cornerRadius = 14
        viewWithText.layer.insertSublayer(makeGradient(forView: viewWithText), at: 0)
//        viewWithText.layer.addSublayer(makeGradient(forView: viewWithText))
        
        
    }
    
    func makeGradient(forView: UIView) -> CAGradientLayer {
        let gradient: CAGradientLayer = CAGradientLayer()
        
        gradient.colors = [UIColor().hex("20BCED").cgColor, UIColor().hex("E778F9").cgColor]
        gradient.locations = [0.0 , 1.0]
        gradient.startPoint = CGPoint(x: 0.0, y: 1.0)
        gradient.endPoint = CGPoint(x: 0.8, y: 1.0)
        gradient.frame = CGRect(x: 0.0, y: 0.0, width: 96.66666666666667, height: forView.frame.size.height)
        
        
        return gradient
    }
}
