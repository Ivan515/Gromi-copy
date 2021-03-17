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
    
    private var isFirst = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
//        configure()
    }
    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        if isFirst == false { return }
        configure()
        isFirst = false
    }
    
    func set(model: AffirmationModel) {
        imageView.image = model.image
        titleLbl.text = model.title.name.localized
    }
    
    func setBreathModel(model: BreathBaseModel) {
        imageView.image = model.image
        titleLbl.text = model.name.localized
    }
}

extension AffirmationCollectionCell {
    func configure() {
        imageView.baseConfig()
        backView.configureShadow()
        backView.baseConfig()
        titleLbl.textAlignment = .center
        titleLbl.textColor = .darkTextColor
    }
}
