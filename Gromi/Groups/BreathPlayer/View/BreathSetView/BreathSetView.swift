//
//  BreathSetView.swift
//  Gromi
//
//  Created by Ivan Apet on 17.03.21.
//

import UIKit

protocol BreathSetDelegate: AnyObject {
    func setCountChanged(newCount: Int)
}

class BreathSetView: BaseNibView {

    @IBOutlet weak var minusBtn: UIButton!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var plusBtn: UIButton!
    @IBOutlet weak var countLbl: UILabel!
    @IBOutlet weak var sessionsLbl: UILabel!
    
    @IBOutlet weak var plusIc: UIImageView!
    @IBOutlet weak var minusIc: UIImageView!
    
    var setCount = 1
    weak var delegate: BreathSetDelegate?
    
    let set = "Set".localized.lowercased()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    @IBAction func minusAction(_ sender: Any) {
        setCount -= 1
        setString(number: setCount)
        minusBtn.isEnabled = setCount > 1
        plusBtn.isEnabled = setCount < 10
        
        minusIc.image = setCount > 1 ? R.image.minus() : R.image.grayMinus()
        plusIc.image = setCount < 10 ? R.image.plus() : R.image.grayPlus()
        
        delegate?.setCountChanged(newCount: setCount)
    }
    
    @IBAction func plusAction(_ sender: Any) {
        setCount += 1
        setString(number: setCount)
        plusBtn.isEnabled = setCount < 10
        minusBtn.isEnabled = setCount > 1
        
        minusIc.image = setCount > 1 ? R.image.minus() : R.image.grayMinus()
        plusIc.image = setCount < 10 ? R.image.plus() : R.image.grayPlus()
        
        delegate?.setCountChanged(newCount: setCount)
    }
    
    func affirmationsState() {
        plusIc.tintColor = .affirmationsColor
        minusIc.tintColor = .affirmationsColor
    }
}

extension BreathSetView {
    func configure() {
//        titleLbl.font = UIFont.systemFont(ofSize: 24, weight: .bold)
//        titleLbl.textColor = UIColor().hex("7987A2")
        setString(number: setCount)
        
        minusBtn.setTitleColor(.breathColor, for: .normal)
        minusBtn.setTitleColor(.disabledColor, for: .disabled)
        
        plusBtn.setTitleColor(.breathColor, for: .normal)
        plusBtn.setTitleColor(.disabledColor, for: .disabled)
        
        minusBtn.isEnabled = setCount > 1
        plusBtn.isEnabled = setCount < 10
    }
    
    func setString(number: Int) {
        countLbl.text = "\(number)"
        if UserDefaults.standard.get(key: .appLanguage) as? String == "en" {
            if number == 1 {
                sessionsLbl.text = "Session".lowercased()
                return
            }
            sessionsLbl.text = "Sessions".lowercased()
            return
        }
        if number == 1 {
            sessionsLbl.text = "Сессия".lowercased()
            return
        }
        if number > 1, number < 5 {
            sessionsLbl.text = "Сессии".lowercased()
            return
        }
        sessionsLbl.text = "Сессий".lowercased()
    }
}
