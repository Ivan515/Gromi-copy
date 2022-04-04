//
//  TreeCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 23.02.21.
//

import UIKit
import SwiftGifOrigin
import KDCircularProgress

class TreeCollectionCell: UICollectionViewCell {

    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var treeImgView: UIImageView!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var counterView: UIView!
    @IBOutlet weak var counterLbl: UILabel!
    @IBOutlet weak var counterSmallCircle: UIImageView!
    @IBOutlet weak var specOfferImg: UIImageView!
    
    private var collectProgressView: KDCircularProgress!
    
    var isHaveReward = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(model: TaskModel, isCompleted: Bool) {
        treeImgView.image = UIImage(named: isCompleted ? model.treeModel?.completedImgName ?? "" : model.treeModel?.mainImgName ?? "")
        nameLbl.text = model.treeModel!.name.localized
        treeImgView.backgroundColor = .clear
        treeImgView.makeRound()
        treeImgView.clipsToBounds = true
        
        counterLbl.text = "\(model.seedsRewardCount)"
        counterView.backgroundColor = isCompleted ?  UIColor().hex("34C759") : UIColor().hex("E3EDF7")
        counterSmallCircle.isHidden = isCompleted
        counterLbl.textColor = isCompleted ? .white : UIColor().hex("7986A2")
        if isCompleted {
            var seedsReward = Double(model.seedsReward())
            if let p = UserDefaults.standard.get(key: .premium) as? Bool, p {
                seedsReward = seedsReward * 1.5
            }
            counterView.isHidden = seedsReward == 0
            counterLbl.text = "\(Int(seedsReward))"
        }
        
        specOfferImg.isHidden = model.id != 1000
        specOfferImg.image = R.image.palmiraIc()
        
        isHaveReward = model.seedsReward() > 0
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
    
    func collectSeeds() {
        collectProgressView = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 115, height: 115))
        configureProgressView(progressView: collectProgressView, centerView: imageView, fillColor: #colorLiteral(red: 0, green: 0.7987864017, blue: 0.2793552876, alpha: 1))
        addSubview(collectProgressView)
        counterView.isHidden = true
        isHaveReward = false
        collectProgressView.animate(toAngle: 360, duration: 2) { _ in
            self.collectProgressView.removeFromSuperview()
            self.shake()
        }
    }
    
    func collectSeeds(completion: @escaping(_ isEnd: Bool) -> ()) {
        collectProgressView = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 115, height: 115))
        configureProgressView(progressView: collectProgressView, centerView: imageView, fillColor: #colorLiteral(red: 0, green: 0.7987864017, blue: 0.2793552876, alpha: 1))
        addSubview(collectProgressView)
        counterView.isHidden = true
        isHaveReward = false
        collectProgressView.animate(toAngle: 360, duration: 2) { _ in
            self.collectProgressView.removeFromSuperview()
            self.shake()
            completion(true)
        }
    }
    
    private func configureProgressView(progressView: KDCircularProgress, centerView: UIView, fillColor: UIColor) {
        progressView.backgroundColor = .clear
        progressView.startAngle = -90
        progressView.progressThickness = 0.3
        progressView.trackThickness = 0.9
        progressView.clockwise = true
        progressView.gradientRotateSpeed = 0
        progressView.roundedCorners = true
        progressView.glowMode = .forward
        progressView.glowAmount = 0.0
        progressView.set(colors: fillColor)
        progressView.trackColor = .clear
        progressView.center = centerView.center
    }
}
