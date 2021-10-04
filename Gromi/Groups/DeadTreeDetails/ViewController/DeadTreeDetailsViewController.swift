//
//  DeadTreeDetailsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 28.09.21.
//

import UIKit

class DeadTreeDetailsViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var infoView: UIView!
    @IBOutlet weak var topInfoView: UIView!
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var afLbl: UILabel!
    @IBOutlet weak var afCircle: UIView!
    @IBOutlet weak var afProgressView: UIView!
    @IBOutlet weak var brLbl: UILabel!
    @IBOutlet weak var brCircle: UIView!
    @IBOutlet weak var brProgressView: UIView!
    
    @IBOutlet weak var progressImgView: UIImageView!
    @IBOutlet weak var deadLbl: UILabel!
    
    @IBOutlet weak var daysTitleLbl: UILabel!
    @IBOutlet weak var daysDescrLbl: UILabel!
    
    @IBOutlet weak var afWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var brWidthConstraint: NSLayoutConstraint!
    
    
    private var isFirst = true
    
    private var model: TaskModel!

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        configureWithModel()
    }
    
    override func viewDidLayoutSubviews() {
        if isFirst == false {return}
        DispatchQueue.main.async {
            self.infoView.configureSmallShadow(blackOpacity: 0.7)
        }
        
        view.layoutIfNeeded()
        isFirst = false
    }
    
    @IBAction func closeAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    
    func set(model: TaskModel) {
        self.model = model
    }
    
    func configureWithModel() {
        titleLbl.text = model.treeModel?.name.localized
        
        daysTitleLbl.text = model.daysString()
        daysDescrLbl.text = "In_a_row".localized.lowercased()
                
        let completedAf = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let afMultip = CGFloat(Float(completedAf) / Float(model.affiramtionsRepeatCount))
        afWidthConstraint.constant = progressImgView.frame.width * afMultip
        
        let completedBr = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        let brMultip = CGFloat(Float(completedBr) / Float(model.breathRepeatCount))
        brWidthConstraint.constant = progressImgView.frame.width * brMultip
    }

}

extension DeadTreeDetailsViewController {
    func configure() {
        view.backgroundColor = .black.withAlphaComponent(0.4)
        
        mainView.layer.cornerRadius = 18
        mainView.layer.borderWidth = 1
        mainView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        mainView.backgroundColor = .mainColor
        
        
        infoView.backgroundColor = .clear
        topInfoView.layer.cornerRadius = 18
        topInfoView.layer.borderWidth = 1
        topInfoView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        topInfoView.backgroundColor = .mainColor
        
        titleLbl.configure(config: .viewControllerTitle)
        descrLbl.configure(config: .descr)
        descrLbl.text = "Dead_tree_details_desr".localized
        descrLbl.changeFont(ofText: "Dead_tree_deatils_selected".localized, with: UIFont.systemFont(ofSize: 14, weight: .bold))
        
        afCircle.baseConfig(isRound: true)
        afCircle.backgroundColor = .affirmationsColor
        
        brCircle.baseConfig(isRound: true)
        brCircle.backgroundColor = .breathColor
        
        afLbl.text = "Affirmations".localized
        brLbl.text = "Breath".localized
        
        afProgressView.layer.cornerRadius = 4
        afProgressView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        afProgressView.layer.borderWidth = 1
        afProgressView.backgroundColor = .affirmationsColor
        
        brProgressView.layer.cornerRadius = 4
        brProgressView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        brProgressView.layer.borderWidth = 1
        brProgressView.backgroundColor = .breathColor
        
        deadLbl.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        deadLbl.textColor = .textMainColor
        deadLbl.text = "Tree_is_dead".localized
    }
}
