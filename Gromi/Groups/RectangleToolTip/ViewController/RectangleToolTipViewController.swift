//
//  RectangleToolTipViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 13.12.21.
//

import UIKit
import SwiftUI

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

class RectangleToolTipViewController: UIViewController {
    
    
    @IBOutlet weak var afView: UIView!
    @IBOutlet weak var brView: UIView!
    @IBOutlet weak var afLbl: UILabel!
    @IBOutlet weak var brLbl: UILabel!
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var actionIcon: UIImageView!
    @IBOutlet weak var toolTipView: UIView!
    
    
    @IBOutlet var btns: [UIButton]!
    
    @IBOutlet weak var botConstraint: NSLayoutConstraint!

    var state: ToolTipState!
    
    weak var delegate: ToolTipDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    @IBAction func afAction(_ sender: Any) {
        AnalyticsManager.shared.logEvent(name: "Tutorial", properties: ["Affirmation_task": "Open"])
        dismiss(animated: true) {
            self.delegate?.affirmationTooltipAction()
        }
    }
    
    @IBAction func brAction(_ sender: Any) {
        AnalyticsManager.shared.logEvent(name: "Tutorial", properties: ["Breath_task": "Open"])
        delegate?.breathToolTipAction()
        dismiss(animated: true, completion: nil)
    }
}

extension RectangleToolTipViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        toolTipView.makeCorners(radius: 14)
        toolTipView.backgroundColor = .mainColor
        
        afView.baseConfig()
        brView.baseConfig()
        
        afLbl.textColor = .affirmationsColor
        afLbl.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        afLbl.text = "Affirmations".localized
        
        brLbl.textColor = .breathColor
        brLbl.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        brLbl.text = "Breath".localized
        
        btns.forEach({$0.titleLabel?.text = ""})
        
        set(state: state)
    }
    
    func set(state: ToolTipState) {
        titleLbl.text = "Tooltip_title".localized
        descrLbl.text = state.descr
        actionIcon.image = state.icon
        
        afView.isHidden = state == .breath
        brView.isHidden = state == .affirm
        
        botConstraint.constant = state.botConstant
        
        view.animate()
    }
}
