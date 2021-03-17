//
//  BreathSetView.swift
//  Gromi
//
//  Created by Ivan Apet on 17.03.21.
//

import UIKit

protocol BreathSetDelegate: class {
    func setCountChanged(newCount: Int)
}

class BreathSetView: BaseNibView {

    @IBOutlet weak var minusBtn: UIButton!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var plusBtn: UIButton!
    
    var setCount = 1
    weak var delegate: BreathSetDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    @IBAction func minusAction(_ sender: Any) {
        setCount -= 1
        titleLbl.text = "\(setCount) set"
        minusBtn.isEnabled = setCount > 1
        plusBtn.isEnabled = setCount < 10
        delegate?.setCountChanged(newCount: setCount)
    }
    
    @IBAction func plusAction(_ sender: Any) {
        setCount += 1
        titleLbl.text = "\(setCount) set"
        plusBtn.isEnabled = setCount < 10
        minusBtn.isEnabled = setCount > 1
        delegate?.setCountChanged(newCount: setCount)
    }
}

extension BreathSetView {
    func configure() {
        titleLbl.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        titleLbl.textColor = UIColor().hex("7987A2")
        titleLbl.text = "\(setCount) set"
        
        minusBtn.setTitleColor(.breathColor, for: .normal)
        minusBtn.setTitleColor(.disabledColor, for: .disabled)
        
        plusBtn.setTitleColor(.breathColor, for: .normal)
        plusBtn.setTitleColor(.disabledColor, for: .disabled)
        
        minusBtn.isEnabled = setCount > 1
        plusBtn.isEnabled = setCount < 10
    }
}
