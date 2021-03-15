//
//  AffirmationVoiceCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 12.03.21.
//

import UIKit

class AffirmationVoiceCollectionCell: UICollectionViewCell {
    
    @IBOutlet weak var photoImgView: UIImageView!
    @IBOutlet weak var selectedDotImg: UIImageView!
    @IBOutlet weak var titleLbl: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(isSelected: Bool, model: ReaderModel) {
        selectedDotImg.isHidden = !isSelected
        titleLbl.text = model.name
        photoImgView.image = model.photo
    }
}

extension AffirmationVoiceCollectionCell {
    func configure() {
        titleLbl.configure(config: .descr)
        photoImgView.makeRound()
    }
}
