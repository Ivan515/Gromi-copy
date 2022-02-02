//
//  CustomAlertView.swift
//  Gromi
//
//  Created by Ivan Apet on 31.01.22.
//

import UIKit

protocol CustomAlertViewDelegate: AnyObject {
    func alertAction(st: CustomAlertView.State)
}

class CustomAlertView: BaseNibView {
    
    enum State {
        case treeStart
        case counter
        case treeEnd
        case af
        case br
    }

    @IBOutlet weak var alertView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var btn: UIButton!
    @IBOutlet weak var topArrow: UIImageView!
    @IBOutlet weak var botArrow: UIImageView!
    
    var state: State = .treeStart
    
    var tapAction: ((_ st: State) -> Void)?
    
    var caDelegate: CustomAlertViewDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
        treeStartState()
    }
    
    @IBAction func btnAction(_ sender: Any) {
        switch state {
        case .treeStart:
            counterState()
        case .counter:
            afState()
        case .treeEnd: break
        
        case .af: break
            
        case .br: break
        }
        caDelegate?.alertAction(st: state)
    }
    
    func set(state: State) {
        self.state = state
        if state == .treeEnd {
            treeEndState()
        }
    }
}

extension CustomAlertView {
    func configure() {
        alertView.backgroundColor = .mainColor
        alertView.baseConfig()
        
        titleLbl.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        titleLbl.textColor = UIColor("23314B")
        
        descrLbl.font = UIFont.systemFont(ofSize: 13)
        descrLbl.textColor = UIColor("23314B")
        
        btn.setTitle("Start".localized, for: .normal)
    }
}

extension CustomAlertView {
    func treeStartState() {
        topArrow.isHidden = false
        botArrow.isHidden = true
        botArrow.alpha = 0
        
        titleLbl.text = "ThisIsTindoel".localized
        descrLbl.text = "YourFirstTree".localized
    }
    
    func counterState() {
        state = .counter
        
        UIView.animate(withDuration: 0.3) {
            self.alertView.alpha = 0
            self.topArrow.alpha = 0
        } completion: { _ in
            self.topArrow.isHidden = true
            self.botArrow.isHidden = false
            self.titleLbl.text = "ToGrwoIt".localized
            self.descrLbl.text = "YouNeed".localized
            self.btn.setTitle("Good".localized, for: .normal)
            self.alertView.layoutIfNeeded()
            UIView.animate(withDuration: 0.3) {
                self.alertView.alpha = 1
                self.botArrow.alpha = 1
            }
        }
    }
    
    func treeEndState() {
        self.titleLbl.text = "TreeGrows".localized
        self.descrLbl.text = "ForTaskDoing".localized
        self.btn.setTitle("Great".localized, for: .normal)
    }
    
    func afState() {
        state = .af
        UIView.animate(withDuration: 0.3) {
            self.alertView.alpha = 0
            self.botArrow.alpha = 0
        }
    }
}
