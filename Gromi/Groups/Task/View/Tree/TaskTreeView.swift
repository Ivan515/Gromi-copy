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
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(title: String, descr: String) {
        titleLbl.text = title
        descrLbl.text = descr
    }
    
    func configureWith(model: TaskModel) {
        
        self.treeImg.image = UIImage(named: model.treeModel!.mainImgName)
        seedsCountLbl.text = "\(model.seedsRewardCount)"
    }

}

extension TaskTreeView {
    func configure() {
        backgroundColor = .mainColor
        titleLbl.configure(config: .viewControllerTitle)
        descrLbl.configure(config: .descr)
        
        treeImg.makeRound()
        
        makeSmallShadowOnBottom(shadowColor: UIColor().hex("8A9BBD").withAlphaComponent(0.38))
        
        seedsView.makeRound()
        seedsView.layer.borderWidth = 1
        seedsView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        seedsView.backgroundColor = UIColor().hex("34C759")
        
        seedsView.makeSmallShadowOnBottomRight(shadowColor: UIColor().hex("050505").withAlphaComponent(0.25))
    }
}
