//
//  TaskTreeView.swift
//  Gromi
//
//  Created by Ivan Apet on 22.03.21.
//

import UIKit

class TaskTreeView: BaseNibView {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var treeImg: UIImageView!
    
    @IBOutlet weak var seedsView: UIView!
    @IBOutlet weak var seedsCountLbl: UILabel!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var betweenConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var imgTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgLeadingConstraint: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(title: String, descr: String) {
        titleLbl.text = title
        descrLbl.text = descr
    }
    
    func configureWith(model: TaskModel) {
        treeImg.image = UIImage(named: model.treeModel!.completedImgName)
        seedsCountLbl.text = "\(model.seedsRewardCount)"
    }

}

extension TaskTreeView {
    func configure() {
        backgroundColor = .mainColor
        titleLbl.configure(config: .viewControllerTitle)
        descrLbl.configure(config: .descr)
        
        
        
        makeSmallShadowOnBottom(shadowColor: UIColor().hex("8A9BBD").withAlphaComponent(0.38))
        
        seedsView.makeRound()
        seedsView.layer.borderWidth = 1
        seedsView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        seedsView.backgroundColor = UIColor().hex("34C759")
        
        seedsView.makeSmallShadowOnBottomRight(shadowColor: UIColor().hex("050505").withAlphaComponent(0.25))
        
        topConstraint.constant = SCREEN_SIZE.height > 800 ? 40 : 10
        betweenConstraint.constant = SCREEN_SIZE.height > 800 ? 13 : 6
        imgHeightConstraint.constant = SCREEN_SIZE.height > 800 ? 292 : 260
        imgTopConstraint.constant = SCREEN_SIZE.height > 800 ? 20 : 10
        imgLeadingConstraint.constant = SCREEN_SIZE.height > 800 ? 20 : 10
        treeImg.makeRound()
        treeImg.layoutSubviews()
    }
}
