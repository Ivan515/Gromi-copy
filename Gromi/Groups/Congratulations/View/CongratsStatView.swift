//
//  CongratsStatView.swift
//  Gromi
//
//  Created by Ivan Apet on 23.03.21.
//

import UIKit

class CongratsStatView: BaseNibView {
    
    enum Mode {
        case affirm
        case breath
        case seeds
        
        var color: UIColor {
            switch self {
            case .affirm: return .affirmationsColor
            case .breath: return .breathColor
            case .seeds: return #colorLiteral(red: 0, green: 0.7987864017, blue: 0.2793552876, alpha: 1)
            }
        }
        
        var title: String {
            switch self {
            case .affirm: return "Affirmations".localized
            case .breath: return "Breath".localized
            case .seeds: return "Seeds".localized
            }
        }
    }
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var minsCountLbl: UILabel!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var minsLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(mode: Mode, minsCount: Int) {
        mainView.backgroundColor = mode.color
        minsCountLbl.text = "\(minsCount)"
        minsLbl.isHidden = mode == .seeds
        titleLbl.text = mode.title
    }
}

extension CongratsStatView {
    func configure() {
        mainView.makeRound()
        mainView.layer.borderWidth = 1
        mainView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        backgroundColor = .mainColor
        
        minsLbl.text = "Min".localized.lowercased()
    }
}

