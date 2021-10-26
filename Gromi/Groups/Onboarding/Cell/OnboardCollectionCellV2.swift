//
//  OnboardCollectionCellV2.swift
//  Gromi
//
//  Created by Ivan Apet on 11.10.21.
//

import UIKit

class OnboardCollectionCellV2: UICollectionViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var botTextLbl: UILabel!
    @IBOutlet weak var imgView1: UIImageView!
    @IBOutlet weak var imgView2: UIImageView!
    @IBOutlet weak var imgView3: UIImageView!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var botConstraint: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(index: Int) {
        switch index {
        case 0:
            titleLbl.text = "OnboardTitle1".localized
            descrLbl.text = ""
            botTextLbl.text = "OnboardBotText".localized.lowercased()
            botTextLbl.text?.append("\n\("Affirmations".localized)")
            botTextLbl.text?.append("\n\("Breath".localized)")
            botTextLbl.changeFont(ofText: "\("Affirmations".localized)\n\("Breath".localized)", with: UIFont.systemFont(ofSize: 18, weight: .bold))
            botTextLbl.changeTextColor(ofText: "\("Affirmations".localized)\n\("Breath".localized)", with: UIColor().hex("23314B"))
            
            imgView1.isHidden = false
            imgView2.isHidden = true
            imgView3.isHidden = true
        case 1:
            titleLbl.text = "OnboardTitle2".localized
            descrLbl.text = "OnboardDescr2".localized
            botTextLbl.text = ""
            imgView1.isHidden = true
            imgView2.isHidden = false
            imgView3.isHidden = true
        case 2:
            titleLbl.text = "OnboardTitle3".localized
            var str = "OnboardDescr3".localized
            str.append("\n\("OnboardSelectedDescr3".localized)")
            descrLbl.text = str
            descrLbl.changeFont(ofText: "OnboardSelectedDescr3".localized, with: UIFont.systemFont(ofSize: 16, weight: .bold))
            descrLbl.changeTextColor(ofText: "OnboardSelectedDescr3".localized, with: .black)
            botTextLbl.text = ""
            imgView1.isHidden = true
            imgView2.isHidden = true
            imgView3.isHidden = false
            imgView3.image = R.image.onboard3()
        case 3:
            titleLbl.text = "OnboardTitle4".localized
            descrLbl.text = "OnboardDescr4".localized
            botTextLbl.text = ""
            imgView1.isHidden = true
            imgView2.isHidden = true
            imgView3.isHidden = false
            imgView3.image = R.image.onboard4()
        default: break
        }
    }

}
 
extension OnboardCollectionCellV2 {
    func configure() {
        configureConstraint()
        titleLbl.configure(config: .viewControllerTitle)
         descrLbl.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        descrLbl.textColor = .textMainColor
        botTextLbl.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        botTextLbl.textColor = .textMainColor
        
        imgView1.image = R.image.onboard1()
        imgView2.image = R.image.onboard2()
        imgView3.image = R.image.onboard3()
        
        imgView1.isHidden = true
        imgView2.isHidden = true
        imgView3.isHidden = true
    }
    
    func configureConstraint() {
        topConstraint.constant = SCREEN_SIZE.height > 800 ? 125 : 41
//        botConstraint.constant = SCREEN_SIZE.height > 800 ? 261 : 200
    }
}
