//
//  AffirmationCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 12.02.21.
//

import UIKit

class AffirmationCollectionCell: UICollectionViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var titleLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
//        configure()
    }
    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        configure()
    }
    
    func set(model: AffirmationModel) {
        imageView.image = model.image
        titleLbl.text = model.title.name.localized
        
//        let paragraphStyle = NSMutableParagraphStyle()
//        paragraphStyle.lineHeightMultiple = 1.01
//
//        titleLbl.attributedText = NSMutableAttributedString(string: model.title.name.localized, attributes: [NSAttributedString.Key.paragraphStyle: paragraphStyle])
    }
}

extension AffirmationCollectionCell {
    func configure() {
        imageView.baseConfig()
        backView.configureShadow()
        backView.baseConfig()
        titleLbl.textAlignment = .center
    }
}
