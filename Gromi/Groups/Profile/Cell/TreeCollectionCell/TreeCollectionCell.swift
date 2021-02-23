//
//  TreeCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 23.02.21.
//

import UIKit

class TreeCollectionCell: UICollectionViewCell {

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var counterView: UIView!
    @IBOutlet weak var counterLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set() {
        imageView.image = R.image.circle()
        counterLbl.text = "50"
    }

}

extension TreeCollectionCell {
    func configure() {
        imageView.makeRound()
        backgroundColor = .mainColor
        counterView.baseConfig(isRound: true)
    }
}
