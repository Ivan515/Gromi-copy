//
//  MainActivityTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 12.02.21.
//

import UIKit

protocol MainActivityDelegate: class {
    func openTasks()
}

class MainActivityTableCell: UITableViewCell {
    
    @IBOutlet weak var mainBackView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    
    @IBOutlet weak var backAffirmationsView: UIView!
    @IBOutlet weak var backBreathView: UIView!
    
    
    @IBOutlet weak var affirmationsLbl: UILabel!
    @IBOutlet weak var breathLbl: UILabel!
    
    @IBOutlet weak var affirmationsValueLbl: UILabel!
    @IBOutlet weak var breathValueLbl: UILabel!
    
    @IBOutlet weak var viewForAnimation: UIView!
    @IBOutlet weak var taskNameLbl: UILabel!
    
    @IBOutlet weak var currentTaskLbl: UILabel!
    @IBOutlet weak var currentTaskDescrLbl: UILabel!
    
    
    private var isFirst = true
    
    var delegate: MainActivityDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()

        mainBackView.makeSmallShadowOnBottom(shadowColor: UIColor().hex("8A9BBD").withAlphaComponent(0.38))
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        configure()
        isFirst = false
    }
    
    @IBAction func taskActionAction(_ sender: Any) {
        delegate?.openTasks()
    }
    
    func set() {
        affirmationsValueLbl.text = "-"
        breathValueLbl.text = "-"
        taskNameLbl.text = "No_tree".localized
        
//        currentTaskLbl.text = "".localized
//        currentTaskDescrLbl.text = "".localized
        currentTaskLbl.isHidden = true
        currentTaskDescrLbl.isHidden = true
    }
   
    
}

extension MainActivityTableCell {
    func configure() {
        mainBackView.backgroundColor = .mainColor
        selectionStyle = .none
        
        
        affirmationsLbl.textColor = .textMainColor
        breathLbl.textColor = .textMainColor
        affirmationsLbl.text = "Affirmations".localized
        breathLbl.text = "Breath".localized
        
        viewForAnimation.backgroundColor = UIColor.white.withAlphaComponent(0.6)
        viewForAnimation.makeRound()
        viewForAnimation.layer.borderWidth = 1
        viewForAnimation.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        titleLbl.text = "Choose_a_tree".localized
        
        taskNameLbl.textColor = .textMainColor
        
        currentTaskLbl.textColor = .textMainColor
        currentTaskDescrLbl.textColor = .textMainColor
    }
}

