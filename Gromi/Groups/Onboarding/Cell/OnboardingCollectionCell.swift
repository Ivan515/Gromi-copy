//
//  OnboardingCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 19.03.21.
//

import UIKit

class OnboardingCollectionCell: UICollectionViewCell {
    
    @IBOutlet weak var image: UIImageView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    
    @IBOutlet weak var titleTopConstraint: NSLayoutConstraint!

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(model: OnboardModel) {
        self.image.image = model.img
        titleLbl.text = model.title
        descrLbl.text = model.descr
    }

}

extension OnboardingCollectionCell {
    func configure() {
        backgroundColor = .clear
        titleLbl.configure(config: .viewControllerTitle)
        descrLbl.configure(config: .descr)
        image.makeRound()
        
        titleTopConstraint.constant = SCREEN_SIZE.height > 700 ? 84 : 44
    }
}
