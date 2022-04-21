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
    @IBOutlet weak var frameImg: UIImageView!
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
        imageView.image = model.smallImg
        titleLbl.text = model.title.name.localized
    }
    
    func setBreathModel(model: BreathBaseModel) {
        imageView.image = model.image
        titleLbl.text = model.name.localized
    }
    
    func selectedState() {
        frameImg.isHidden = false
        backView.layer.borderWidth = 0
        imageView.layer.borderWidth = 0
        backView.layer.sublayers?.first?.isHidden = true
        backView.layer.sublayers?[1].isHidden = true
        titleLbl.textColor = UIColor().hex("E1670C")
        titleLbl.font = UIFont.systemFont(ofSize: 15, weight: .bold)
    }
    
    func defState() {
        frameImg.isHidden = true
        backView.layer.borderWidth = 1
        imageView.layer.borderWidth = 1
        backView.layer.sublayers?.first?.isHidden = false
        backView.layer.sublayers?[1].isHidden = false
        titleLbl.textColor = .darkTextColor
        titleLbl.font = UIFont.systemFont(ofSize: 15, weight: .regular)
    }
}

extension AffirmationCollectionCell {
    func configure() {
        imageView.baseConfig()
        backView.configureShadow()
        backView.baseConfig()
        titleLbl.textAlignment = .center
        titleLbl.textColor = .darkTextColor
        frameImg.isHidden = true
    }
}
