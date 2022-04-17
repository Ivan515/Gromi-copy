//
//  OneFeatureView.swift
//  Gromi
//
//  Created by Ivan Apet on 14.04.22.
//

import UIKit

class OneFeatureView: BaseNibView {
  
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var insideView: UIView!
    @IBOutlet weak var img: UIImageView!
    @IBOutlet weak var textLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(img: UIImage, title: String) {
        self.img.image = img
        textLbl.text = title
        backgroundColor = .mainColor
        mainView.backgroundColor = .clear
    }
    
}

extension OneFeatureView {
    func configure() {
//        mainView.makeRound()
//        insideView.makeRound()
//        insideView.backgroundColor = .mainColor
//        mainView.configureSmallShadow()
        
//        insideView.makeGradient(colors: [UIColor("C2D9ED").withAlphaComponent(0.3).cgColor, UIColor("FFFFFF").withAlphaComponent(0.3).cgColor,], isHorizontal: false)
        
        textLbl.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        textLbl.textColor = UIColor("7987A2")
    }
}
