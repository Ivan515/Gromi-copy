//
//  BreathDescriptionView.swift
//  Gromi
//
//  Created by Ivan Apet on 9.03.21.
//

import UIKit

class BreathDescriptionView: BaseNibView {
    
    enum State {
        case inhale
        case exhale
        case hold
        
        var width: CGFloat {
            switch self {
            case .inhale: return 12//32
            case .exhale: return 12
            case .hold: return 12
            }
        }
        
        var title: String {
            switch self {
            case .inhale: return "Inhale".localized
            case .exhale: return "Exhale".localized
            case .hold: return "Hold".localized
            }
        }
        
    }
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var durationLbl: UILabel!
    @IBOutlet weak var circleView: UIView!
    
    @IBOutlet weak var widthConstraint: NSLayoutConstraint!

    override func awakeFromNib() {
        super.awakeFromNib()
//        configure()
    }
    
    func set(state: State, duration: Int) {
        widthConstraint.constant = state.width
        circleView.layoutIfNeeded()
        configure()
        
        titleLbl.text = state.title
        durationLbl.text = "\(duration) \("Sec".localized.lowercased())"
        
//        if state == .hold {
            circleView.makeDasshedBorder(isSmall: true)
            circleView.layer.borderWidth = 0
//            return
//        }
//        circleView.layer.borderWidth = 1
//        circleView.layer.borderColor = UIColor.breathColor.cgColor
    }
}

extension BreathDescriptionView {
    func configure() {
        circleView.makeRound()
        circleView.backgroundColor = .mainColor
        circleView.layer.borderWidth = 1
        circleView.layer.borderColor = UIColor.breathColor.cgColor
        
        titleLbl.configure(config: .descr)
        durationLbl.configure(config: .descr)
    }
}
