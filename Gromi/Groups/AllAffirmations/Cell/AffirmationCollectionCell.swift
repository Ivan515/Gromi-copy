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
    }
}

extension AffirmationCollectionCell {
    func configure() {
        configureShadow()
        backView.baseConfig()
    }
}
