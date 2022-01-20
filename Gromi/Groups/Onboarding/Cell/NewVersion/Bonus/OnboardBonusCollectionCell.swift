//
//  OnboardBonusCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 18.01.22.
//

import UIKit

protocol OnboardEndDelegate: AnyObject {
    func endOnboarding()
}

class OnboardBonusCollectionCell: UICollectionViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var bbackView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var actionBackView: UIView!
    @IBOutlet weak var actionBtn: UIButton!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var botConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var botBtnConstraint: NSLayoutConstraint!

    weak var delegate: OnboardEndDelegate?
    
    var isFirst = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        if isFirst == false {return}
        backView.configureSmallShadow()
        isFirst = false
    }

    @IBAction func endAction(_ sender: Any) {
        delegate?.endOnboarding()
    }
}

extension OnboardBonusCollectionCell {
    func configure() {
        backgroundColor = .mainColor

        titleLbl.configure(config: .viewControllerTitle)
        titleLbl.text = "Onboard_bonus_title".localized
        
        descrLbl.configure(config: .onboardDescr)
        descrLbl.text = "Onboard_bonus_descr".localized
        
        backView.baseConfig()
//        backView.configureSmallShadow()
        
        bbackView.backgroundColor = .mainColor
        
        tableView.register(cellClass: OneBonusTableCell.self)
        tableView.separatorStyle = .none
        tableView.isScrollEnabled = false
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        
        actionBackView.configureSmallShadow()
        actionBackView.baseConfig()

        actionBtn.mainConfig(title: "Continue".localized)
        actionBtn.backgroundColor = UIColor().hex("007AFF")
        actionBtn.setTitleColor(.white, for: .normal)
        actionBtn.isEnabled = true
        
        topConstraint.constant = SCREEN_SIZE.height < 800 ? 69 : 96
        botConstraint.constant = SCREEN_SIZE.height < 800 ? 134 : 179
        viewHeightConstraint.constant = SCREEN_SIZE.height < 800 ? 360 : 391
        botBtnConstraint.constant = SCREEN_SIZE.height < 800 ? 44 : 60
    }
}

extension OnboardBonusCollectionCell: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 4
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(ofType: OneBonusTableCell.self)
        switch indexPath.row {
        case 0: cell.set(img: R.image.trees_button()!, title: "Bonus1".localized)
        case 1: cell.set(img: R.image.dayss_button()!, title: "Bonus2".localized)
        case 2: cell.set(img: R.image.win_button()!, title: "Bonus3".localized)
        case 3: cell.set(img: R.image.seeds_button()!, title: "Bonus4".localized)
        default: break
        }
        return cell
    }
}
