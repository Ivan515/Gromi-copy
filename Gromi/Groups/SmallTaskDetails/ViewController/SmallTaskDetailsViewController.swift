//
//  SmallTaskDetailsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 3.09.21.
//

import UIKit

class SmallTaskDetailsViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var daysLbl: UILabel!
    @IBOutlet weak var rowLbl: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var topViewMain: UIView!
    @IBOutlet weak var treeNameLbl: UILabel!
    @IBOutlet weak var priceLbl: UILabel!
    @IBOutlet weak var priceDotView: UIView!
    @IBOutlet weak var priceValueLbl: UILabel!
    @IBOutlet weak var giveLbl: UILabel!
    @IBOutlet weak var giveDotView: UIView!
    @IBOutlet weak var giveValueLbl: UILabel!

    @IBOutlet weak var givesSeedsLbl: UILabel!
    
    @IBOutlet weak var perDayMainView: UIView!
    
    @IBOutlet weak var offerImg: UIImageView!
    
    @IBOutlet weak var taskBackView: UIView!
    @IBOutlet weak var taskMainView: UIView!
    @IBOutlet weak var taskCountLbl: UILabel!
    @IBOutlet weak var taskDescrLbl: UILabel!
    
    
    @IBOutlet weak var mainHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var bigCircleHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var mainLeadingConstraint: NSLayoutConstraint!

    private var isFirst = true
    private var model: TaskModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        configureModel()
    }
    
    override func viewDidLayoutSubviews() {
        if isFirst == false {return}
        DispatchQueue.main.async {
            self.topView.configureSmallShadow(blackOpacity: 0.7)
            self.taskBackView.configureSmallShadow(blackOpacity: 0.7)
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
    
    func configureModel() {
        imgView.image = UIImage(named: model.treeModel?.mainImgName ?? "")
        treeNameLbl.text = model.treeModel?.name.localized
        
        daysLbl.text = model.daysString()
        
        imgView.layoutIfNeeded()
        imgView.makeRound()
        
        priceValueLbl.text = "\(model.treeCost) \("Seeds".localized.lowercased())"
        giveValueLbl.text = "\(model.seedsRewardCount)"
        
        priceValueLbl.changeFont(ofText: "Seeds".localized.lowercased(), with: UIFont.systemFont(ofSize: 12, weight: .medium))
        priceValueLbl.changeTextColor(ofText: "Seeds".localized.lowercased(), with: UIColor().hex("7987A2"))
        
        giveValueLbl.changeFont(ofText: "Seeds".localized.lowercased(), with: UIFont.systemFont(ofSize: 12, weight: .medium))
        giveValueLbl.changeTextColor(ofText: "Seeds".localized.lowercased(), with: UIColor().hex("7987A2"))
        
        perDayMainView.isHidden = true
        
        offerImg.isHidden = model.id != 1000
        offerImg.image = R.image.palmiraIc()
        
        imgView.isHidden = model.id == 1000
    }
}

extension SmallTaskDetailsViewController {
    func configure() {
        view.backgroundColor = .black.withAlphaComponent(0.4)
        
        mainView.baseConfig(isRound: false)
        mainView.layer.cornerRadius = 18
        mainView.layer.borderWidth = 1
        mainView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        topView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        topViewMain.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        
       
        giveDotView.backgroundColor = .clear
        
        priceDotView.backgroundColor = .clear
        
        imgView.makeRound()
        imgView.backgroundColor = .white
        
        configureLbls()
        
        taskBackView.backgroundColor = .mainColor
        taskBackView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
        taskMainView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
        
        mainHeightConstraint.constant = SCREEN_SIZE.height > 800 ? 620 : 540
        imgHeightConstraint.constant = SCREEN_SIZE.height > 800 ? 260 : 180
        bigCircleHeightConstraint.constant = SCREEN_SIZE.height > 800 ? 292 : 202
        mainLeadingConstraint.constant = SCREEN_SIZE.height > 800 ? 20 : 12
    }
    
    func configureLbls() {
        rowLbl.textColor = UIColor("7987A2")
        rowLbl.text = "In_a_row".localized.lowercased()
        
        priceLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        priceLbl.textColor = UIColor("7987A2")
        priceLbl.text = "Price".localized
        
        priceValueLbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        priceValueLbl.textColor = UIColor("23314B")
        
        giveLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        giveLbl.textColor = UIColor("7987A2")
        giveLbl.text = "Gives".localized
        
        giveValueLbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        giveValueLbl.textColor = UIColor("23314B")
        
        taskCountLbl.font = UIFont.systemFont(ofSize: 36, weight: .light)
        taskCountLbl.textColor = UIColor("3E4857")
        let c = model.affiramtionsRepeatCount + model.breathRepeatCount
        taskCountLbl.text = "\(c)"
        
        taskDescrLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        taskDescrLbl.textColor = UIColor("7987A2")
        taskDescrLbl.text = "TaskCount".localized
        
        givesSeedsLbl.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        givesSeedsLbl.textColor = UIColor().hex("7987A2")
        givesSeedsLbl.text = "SeedssInDay".localized.lowercased()
    }
}
