//
//  TreeCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 23.02.21.
//

import UIKit
import SwiftGifOrigin

class TreeCollectionCell: UICollectionViewCell {

    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var treeImgView: UIImageView!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var counterView: UIView!
    @IBOutlet weak var counterLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(model: TaskModel, isCompleted: Bool) {
        counterLbl.text = "\(model.seedsRewardCount)"
//        treeImgView.image = UIImage.gif(url: model.getLastIdleGif()!.absoluteString)
        treeImgView.image = UIImage(named: isCompleted ? model.treeModel?.completedImgName ?? "" : model.treeModel?.mainImgName ?? "")
        nameLbl.text = model.treeModel!.name
        treeImgView.backgroundColor = .clear
        treeImgView.makeRound()
        treeImgView.clipsToBounds = true
    }

}

extension TreeCollectionCell {
    func configure() {
        imageView.image = R.image.circle()
        treeImgView.makeRound()
        imageView.makeRound()
        backgroundColor = .mainColor
        counterView.baseConfig(isRound: true)
    }
}
