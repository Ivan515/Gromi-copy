//
//  CustomSegmentSelector.swift
//  Gromi
//
//  Created by Ivan Apet on 18.02.21.
//

import UIKit

class CustomSegmentSelector: UIView {

    @IBOutlet weak var segmentFirstLbl: UILabel!
    @IBOutlet weak var segmentSecLbl: UILabel!
    @IBOutlet weak var segmentThirdLbl: UILabel!
    
    @IBOutlet var allLbls: [UILabel]!
    
    @IBOutlet weak var selectedImg: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        changeAction(activeLbl: segmentSecLbl)
        configure()
    }

    @IBAction func firstSegmentAction(_ sender: Any) {
        changeAction(activeLbl: segmentFirstLbl)
    }
    
    @IBAction func secondSegmentAction(_ sender: Any) {
        changeAction(activeLbl: segmentSecLbl)
    }
    
    @IBAction func thirdSegmentAction(_ sender: Any) {
        changeAction(activeLbl: segmentThirdLbl)
    }
    
    func changeAction(activeLbl: UILabel) {
        allLbls.forEach { (lbl) in
            lbl.font = UIFont.systemFont(ofSize: 18)
            lbl.textColor = #colorLiteral(red: 0.4638357162, green: 0.5419210792, blue: 0.6547273993, alpha: 1)
        }
        activeLbl.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        activeLbl.textColor = .black
        UIView.animate(withDuration: 0.3) {
            self.selectedImg.center = activeLbl.center
            self.layoutIfNeeded()
        }
    }
}

extension CustomSegmentSelector {
    func configure() {
        segmentFirstLbl.text = "Day".localized
        segmentSecLbl.text = "Week".localized
        segmentThirdLbl.text = "Month".localized
    }
}
