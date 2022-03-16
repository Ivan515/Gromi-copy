//
//  ToolTipViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 22.03.21.
//

import UIKit

protocol ToolTipDelegate: class {
    func affirmationTooltipAction()
    func breathToolTipAction()
}

enum ToolTipState {
    case affirm
    case breath
    
    var descr: String {
        switch self {
        case .affirm: return "Tooltip_affirmation".localized
        case .breath: return "Tooltip_breath".localized
        }
    }
    
    var icon: UIImage {
        switch self {
        case .affirm: return R.image.orangeDot()!
        case .breath: return R.image.blueDot()!
        }
    }
    
    var botConstant: CGFloat {
        switch self {
        case .affirm: return 14
        case .breath: return -74
        }
    }
}


class ToolTipViewController: UIViewController {
//    enum State {
//        case affirm
//        case breath
//
//        var descr: String {
//            switch self {
//            case .affirm: return "Tooltip_affirmation".localized
//            case .breath: return "Tooltip_breath".localized
//            }
//        }
//
//        var icon: UIImage {
//            switch self {
//            case .affirm: return R.image.orangeDot()!
//            case .breath: return R.image.blueDot()!
//            }
//        }
//    }

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var actionIcon: UIImageView!
    
    @IBOutlet weak var toolTipView: UIView!
    @IBOutlet weak var affirmIc: UIImageView!
    @IBOutlet weak var breathIc: UIImageView!
    @IBOutlet weak var arrowIc: UIImageView!
    
    @IBOutlet weak var afLbl: UILabel!
    @IBOutlet weak var brLbl: UILabel!
    
    @IBOutlet weak var afBtn: UIButton!
    @IBOutlet weak var brBtn: UIButton!
    
    @IBOutlet weak var leadingToolTipConstraint: NSLayoutConstraint!
    @IBOutlet weak var leadingArrowConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var mainBotCostraint: NSLayoutConstraint!
    
    weak var delegate: ToolTipDelegate?
    
    var state: ToolTipState!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    @IBAction func affirmationAction(_ sender: Any) {
//        set(state: .breath)
        AnalyticsManager.shared.logEvent(name: "Tutorial", properties: ["Affirmation_task": "Open"]) //Analytycs#
        dismiss(animated: true) {
            self.delegate?.affirmationTooltipAction()
        }
//        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func breathAction(_ sender: Any) {
//        set(state: .affirm)
        AnalyticsManager.shared.logEvent(name: "Tutorial", properties: ["Breath_task": "Open"]) //Analytycs#
        delegate?.breathToolTipAction()
        dismiss(animated: true, completion: nil)
    }
    
    func set(state: ToolTipState) {
        titleLbl.text = "Tooltip_title".localized
        descrLbl.text = state.descr
        actionIcon.image = state.icon
        
        affirmIc.isHidden = state != .affirm
        breathIc.isHidden = state != .breath
        
        afLbl.isHidden = state != .affirm
        brLbl.isHidden = state != .breath
        
        afBtn.isHidden = state != .affirm
        brBtn.isHidden = state != .breath
        
        if state == .breath {
            leadingToolTipConstraint.constant = SCREEN_SIZE.width - toolTipView.frame.width - 20
            leadingArrowConstraint.constant = toolTipView.frame.width - arrowIc.frame.width - 29
            
        } else {
            leadingToolTipConstraint.constant = 20
            leadingArrowConstraint.constant = 29
        }
        
        view.animate()
    }
}

extension ToolTipViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        toolTipView.makeCorners(radius: 14)
        toolTipView.backgroundColor = .mainColor
        
        afLbl.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        afLbl.textColor = .white
        afLbl.text = "Affirmations".localized
        
        brLbl.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        brLbl.textColor = .white
        brLbl.text = "Breath".localized
        
        set(state: state)
        
//        mainBotCostraint.constant = SCREEN_SIZE.height == 812 ? 85 : 135                           // X
//        mainBotCostraint.constant = SCREEN_SIZE.height >= 844 ? 115 : mainBotCostraint.constant     // 13 pro
//        mainBotCostraint.constant = SCREEN_SIZE.height <= 736 ? 63 : mainBotCostraint.constant
//        mainBotCostraint.constant = SCREEN_SIZE.height <= 667 ? 87 : mainBotCostraint.constant      // 8 7 6
//        mainBotCostraint.constant = SCREEN_SIZE.height >= 900 ? 217 : mainBotCostraint.constant
//        mainBotCostraint.constant = SCREEN_SIZE.height == 896 ? 187 : mainBotCostraint.constant
        switch SCREEN_SIZE.height {
        case 568: mainBotCostraint.constant = 63
        case 667: mainBotCostraint.constant = 87
        case 812: mainBotCostraint.constant = 75
        case 847, 844: mainBotCostraint.constant = 109
        case 896: mainBotCostraint.constant = 187
        case 926: mainBotCostraint.constant = 217
        default:  mainBotCostraint.constant = 135
        }
    }
}
