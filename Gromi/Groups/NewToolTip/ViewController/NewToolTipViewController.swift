//
//  NewToolTipViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 31.01.22.
//

import UIKit

class NewToolTipViewController: UIViewController {
    
    @IBOutlet weak var viewWithImg: UIView!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var circleView: UIView!
    @IBOutlet weak var viewWithAlert: CustomAlertView!
    @IBOutlet weak var counterLbl: UILabel!
    
    @IBOutlet weak var viewWithAfBr: UIView!
    @IBOutlet weak var tooltipView: UIView!
    
    @IBOutlet weak var afView: UIView!
    @IBOutlet weak var brView: UIView!
    
    @IBOutlet weak var afLbl: UILabel!
    @IBOutlet weak var brLbl: UILabel!
    
    @IBOutlet weak var toolTipTitleLbl: UILabel!
    @IBOutlet weak var toolTipDescrLbl: UILabel!
    
    @IBOutlet weak var viewWithAlertHeight: NSLayoutConstraint!
    @IBOutlet weak var tooltipleadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var arrowLeadingConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnsBotConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var toolTipBotConstraint: NSLayoutConstraint!
    
    var state: CustomAlertView.State!
    var toolTipState: ToolTipState?
    
    weak var delegate: ToolTipDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    @IBAction func afAction(_ sender: Any) {
        dismiss(animated: true)
        delegate?.affirmationTooltipAction()
    }
    
    @IBAction func brAction(_ sender: Any) {
        dismiss(animated: true)
        delegate?.breathToolTipAction()
    }
}

extension NewToolTipViewController {
    func configure() {
        topConstraint.constant = SCREEN_SIZE.height > 700 ? 211 : 135
        topConstraint.constant = SCREEN_SIZE.height == 812 ? 170 : topConstraint.constant
        viewWithAlertHeight.constant = SCREEN_SIZE.height > 700 ? 270 : 220
//        viewWithAlertHeight.constant = SCREEN_SIZE.height == 812 ? 320 : viewWithAlertHeight.constant
        btnsBotConstraint.constant = SCREEN_SIZE.height > 700 ? 95 : 60
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        confiugreAfBr()
//        if toolTipState == .breath {
//            configureToolTipBR()
//            return
//        }
        
        
        viewWithImg.makeRound()
        imgView.makeRound()
        let m = state == .treeEnd ? AllTasksArray.first!.getIdleGifFor(stage: 2) : AllTasksArray.first!.getIdleGifFor(stage: 1)
        imgView.image = UIImage.gif(url: m!.absoluteString)

        circleView.makeRound()
        circleView.backgroundColor = .mainColor
        
        viewWithAlert.caDelegate = self
        
        if state != nil {
            viewWithAlert.set(state: state)
        }
        
        counterLbl.isHidden = true
        counterLbl.textColor = .white
        counterLbl.font = UIFont.systemFont(ofSize: 36, weight: .light)
        counterLbl.text = "2"
    }
    
    func configureToolTipBR() {
        
        viewWithAfBr.isHidden = false
        brView.alpha = 1
        brView.isHidden = false
        viewWithAfBr.alpha = 1
        viewWithImg.isHidden = true
//        circleView.isHidden = true
        viewWithAlert.isHidden = true
        counterLbl.isHidden = true
        
        toolTipTitleLbl.text = "MakeBr".localized
        toolTipDescrLbl.text = "MakeBrDescr".localized
        
        tooltipleadingConstraint.constant = SCREEN_SIZE.width - tooltipView.frame.width - 20
        arrowLeadingConstraint.constant = tooltipView.frame.width - 29 - 40
    }
    
    func configureToolTipAF() {
        toolTipTitleLbl.text = "ListenAf".localized
        toolTipDescrLbl.text = "ToDoTask".localized
    }

    func confiugreAfBr() {
        viewWithAfBr.isHidden = true
        viewWithAfBr.alpha = 0
        tooltipView.baseConfig()
        
        afLbl.textColor = UIColor("E3EDF7")
        afLbl.font = UIFont.systemFont(ofSize: 13, weight: .medium)
        afLbl.text = "Affirmations".localized
        
        brLbl.textColor = UIColor("E3EDF7")
        brLbl.font = UIFont.systemFont(ofSize: 13, weight: .medium)
        brLbl.text = "Breath".localized
        
        afView.alpha = 0
        afView.isHidden = true
        
        brView.alpha = 0
        brView.isHidden = true
    }
    
}

extension NewToolTipViewController: CustomAlertViewDelegate {
    func alertAction(st: CustomAlertView.State) {
        state = st
        switch st {
        case .counter:
            configureToolTipAF()
            circleView.alpha = 0
            counterLbl.isHidden = false
            viewWithAlertHeight.constant = SCREEN_SIZE.height >= 812 ? 340 : 330
//            toolTipBotConstraint.constant = SCREEN_SIZE.height <= 812 ? -100 : -10
        case .af:
            viewWithAfBr.isHidden = false
            afView.alpha = 1
            afView.isHidden = false
            viewWithAfBr.alpha = 1
            counterLbl.alpha = 0
//            toolTipBotConstraint.constant = -10
        case .treeEnd:
            configureToolTipBR()
            UIView.animate(withDuration: 0.3) {
                self.circleView.alpha = 0
            }
            
        default: break
        }
        
            
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }
}
