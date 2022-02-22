//
//  TreeOfferView.swift
//  Gromi
//
//  Created by Ivan Apet on 21.02.22.
//

import UIKit

protocol OfferMainViewDelegate: AnyObject {
    func openOffer()
}

class TreeOfferView: BaseNibView {
    
    @IBOutlet weak var viewWithText: UIView!
    @IBOutlet weak var textLbl: UILabel!
    
    weak var delegate: OfferMainViewDelegate?

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    @IBAction func offerAction(_ sender: Any) {
        delegate?.openOffer()
    }
    
}

extension TreeOfferView {
    func configure() {
        textLbl.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        textLbl.textColor = .white
        textLbl.text = "1д 12ч"
        
        viewWithText.layoutIfNeeded()
        
        viewWithText.layer.cornerRadius = 14
        viewWithText.layer.insertSublayer(makeGradient(forView: viewWithText), at: 0)
//        viewWithText.layer.addSublayer(makeGradient(forView: viewWithText))
        
        
    }
    
    func makeGradient(forView: UIView) -> CAGradientLayer {
        let gradient: CAGradientLayer = CAGradientLayer()
        
        gradient.colors = [UIColor().hex("20BCED").cgColor, UIColor().hex("E778F9").cgColor]
        gradient.locations = [0.0 , 1.0]
        gradient.startPoint = CGPoint(x: 0.0, y: 1.0)
        gradient.endPoint = CGPoint(x: 0.8, y: 1.0)
        gradient.frame = CGRect(x: 0.0, y: 0.0, width: forView.frame.size.width, height: forView.frame.size.height)
        
        
        return gradient
    }
}
