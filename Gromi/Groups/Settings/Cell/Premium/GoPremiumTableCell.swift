//
//  GoPremiumTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 1.03.22.
//

import UIKit

protocol GoPremiumTableCellDelegate: AnyObject {
    func openPaywall()
}

class GoPremiumTableCell: UITableViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var mainShadowView: UIView!
    @IBOutlet weak var iconImg: UIImageView!
    @IBOutlet weak var mainTitleLbl: UILabel!
    @IBOutlet weak var chevronIc: UIImageView!
    @IBOutlet weak var endDateLbl: UILabel!
    
    weak var delegate: GoPremiumTableCellDelegate?
    
    private var isFirst = true
    
    var isPremium = UserDefaults.standard.get(key: .premium) as? Bool ?? false

    override func awakeFromNib() {
        super.awakeFromNib()
//        configure()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        if isPremium {
            mainView.configureSmallShadow()
            mainShadowView.backgroundColor = .mainColor
        }
        isFirst = false
    }
    
    @IBAction func goAction(_ sender: Any) {
        if isPremium == false {
            delegate?.openPaywall()
        }
    }
}

extension GoPremiumTableCell {
    func configure() {
        selectionStyle = .none
        mainView.baseConfig()
        backgroundColor = .mainColor
        
        mainShadowView.backgroundColor = .clear
        mainShadowView.layer.cornerRadius = 8
        
        titleLbl.textColor = UIColor("7987A2")
        titleLbl.font = UIFont.systemFont(ofSize: 14)
        
        endDateLbl.font = UIFont.systemFont(ofSize: 12)
        endDateLbl.textColor = UIColor("7987A2")
        
        // проверка на мембера
        if isPremium {
            subscriberConfig()
            return
        }
        configNoSubscriber()
    }
    
    func configNoSubscriber() {
        titleLbl.text = "Subscription".localized
        mainTitleLbl.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        mainTitleLbl.textColor = .white
        mainTitleLbl.text = "Go Premium"
        iconImg.image = R.image.crownWhite()
        chevronIc.tintColor = .white
        mainView.layer.insertSublayer(makeGradient(forView: mainView), at: 0)
        mainView.clipsToBounds = true
        endDateLbl.isHidden = true
        
        chevronIc.isHidden = false
    }
    
    func subscriberConfig() {
//        mainView.backgroundColor = .red
        titleLbl.text = "Подписка оформлена"
        mainTitleLbl.font = UIFont.systemFont(ofSize: 16)
        mainTitleLbl.textColor = .black
        mainTitleLbl.text = "Gromi Premium Member"
        iconImg.image = R.image.crownGradient()
        chevronIc.tintColor = UIColor("7987A2")
        endDateLbl.isHidden = false
        endDateLbl.text = "30.10.2022"
        
        chevronIc.isHidden = true
    }
    
    func makeGradient(forView: UIView) -> CAGradientLayer {
        let gradient: CAGradientLayer = CAGradientLayer()

        gradient.colors = [UIColor().hex("09BDD6").cgColor, UIColor().hex("1D68D9").cgColor]
        gradient.locations = [0.0 , 1.0]
        gradient.startPoint = CGPoint(x: 0.0, y: 0.0)
        gradient.endPoint = CGPoint(x: 0.0, y: 1.0)
        gradient.frame = CGRect(x: 0.0, y: 0.0, width: SCREEN_SIZE.width - 32, height: forView.frame.size.height)
        
        return gradient
    }
}
