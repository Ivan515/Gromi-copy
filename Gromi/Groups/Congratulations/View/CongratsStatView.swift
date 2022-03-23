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
        
        var icon: UIImage {
            switch self {
            case .affirm: return R.image.congratAf()!
            case .breath: return R.image.congratBreath()!
            case .seeds: return R.image.congratSeeds()!
            }
        }
    }
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var minsCountLbl: UILabel!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var minsLbl: UILabel!
    
    @IBOutlet weak var iconImg: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(mode: Mode, timesCount: Int) {
        mainView.backgroundColor = mode.color
        titleLbl.text = "\(timesCount)"
//        minsLbl.isHidden = mode == .seeds
//        titleLbl.text = mode.title
        
        if timesCount > 1, timesCount < 5 {
            minsLbl.text = "Timess".localized.lowercased()
        } else {
            minsLbl.text = "Times".localized.lowercased()
            let locale = UserDefaults.standard.get(key: .appLanguage) as? String
            if locale == "en", timesCount == 1 {
                minsLbl.text = "time"
            }
        }
        if mode == .seeds {
            minsLbl.text = "Seedss".localized.lowercased()
        }
        iconImg.image = mode.icon
    }
}

extension CongratsStatView {
    func configure() {
        mainView.makeRound()
        mainView.layer.borderWidth = 1
        mainView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        backgroundColor = .mainColor
        
        titleLbl.font = UIFont.systemFont(ofSize: 22)
        titleLbl.textColor = UIColor("23314B")
        
        minsLbl.font = UIFont.systemFont(ofSize: 12)
    }
}

