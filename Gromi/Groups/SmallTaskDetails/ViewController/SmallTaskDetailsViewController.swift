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
    
    @IBOutlet weak var afView: UIView!
    @IBOutlet weak var afViewMain: UIView!
    @IBOutlet weak var afDotView: UIView!
    @IBOutlet weak var afTitleLbl: UILabel!
    @IBOutlet weak var afValueLbl: UILabel!
    @IBOutlet weak var afTimeLbl: UILabel!
    
    @IBOutlet weak var brView: UIView!
    @IBOutlet weak var brViewMain: UIView!
    @IBOutlet weak var brDotView: UIView!
    @IBOutlet weak var brTitleLbl: UILabel!
    @IBOutlet weak var brValueLbl: UILabel!
    @IBOutlet weak var brTimeLbl: UILabel!
    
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
            self.afView.configureSmallShadow(blackOpacity: 0.7)
            self.brView.configureSmallShadow(blackOpacity: 0.7)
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
        
        afValueLbl.text = "\(model.availableAffirmationsPerDay)"
        brValueLbl.text = "\(model.availableBreathPerDay)"
//        circleImg.image = R.image.circleForDetails()//isCompleted ? R.image.greenCircle() : R.image.circle()
        
//        topConstraint.constant = SCREEN_SIZE.height > 700 ? 15 : 0
//        bigImgWidthConstraint.constant = SCREEN_SIZE.height > 700 ? 292 : 242
        imgView.layoutIfNeeded()
        imgView.makeRound()
        
        priceValueLbl.text = "\(model.treeCost) \("Seeds".localized.lowercased())"
        giveValueLbl.text = "\(model.seedsRewardCount) \("Seeds".localized.lowercased())"
        
        priceValueLbl.changeFont(ofText: "Seeds".localized.lowercased(), with: UIFont.systemFont(ofSize: 12, weight: .medium))
        priceValueLbl.changeTextColor(ofText: "Seeds".localized.lowercased(), with: UIColor().hex("7987A2"))
        
        giveValueLbl.changeFont(ofText: "Seeds".localized.lowercased(), with: UIFont.systemFont(ofSize: 12, weight: .medium))
        giveValueLbl.changeTextColor(ofText: "Seeds".localized.lowercased(), with: UIColor().hex("7987A2"))
        
        afTimeLbl.text = model.availableAffirmationsPerDay > 1 ? "Times_a_day".localized.lowercased() : "Time_a_day".localized.lowercased()
        brTimeLbl.text = model.availableBreathPerDay > 1 ? "Times_a_day".localized.lowercased() : "Time_a_day".localized.lowercased()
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
        
        afView.customCorners(corners: [.layerMinXMaxYCorner])
        afViewMain.customCorners(corners: [.layerMinXMaxYCorner])
        
        brView.customCorners(corners: [.layerMaxXMaxYCorner])
        brViewMain.customCorners(corners: [.layerMaxXMaxYCorner])
        
        giveDotView.makeRound()
        giveDotView.backgroundColor = UIColor().hex("34C759")
        giveDotView.layer.borderWidth = 1
        giveDotView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        priceDotView.makeRound()
        priceDotView.backgroundColor = UIColor().hex("34C759")
        priceDotView.layer.borderWidth = 1
        priceDotView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        afDotView.baseConfig(isRound: true)
        afDotView.backgroundColor = .affirmationsColor
        
        brDotView.baseConfig(isRound: true)
        brDotView.backgroundColor = .breathColor
        
        imgView.makeRound()
        imgView.backgroundColor = .white
        
        configureLbls()
        
        mainHeightConstraint.constant = SCREEN_SIZE.height > 800 ? 620 : 480
        imgHeightConstraint.constant = SCREEN_SIZE.height > 800 ? 260 : 180
        bigCircleHeightConstraint.constant = SCREEN_SIZE.height > 800 ? 292 : 202
        mainLeadingConstraint.constant = SCREEN_SIZE.height > 800 ? 20 : 12
    }
    
    func configureLbls() {
        afTitleLbl.text = "Affirmations".localized
        afTitleLbl.textColor = .titleTextColor
        afValueLbl.textColor = .titleTextColor
        afTimeLbl.textColor = .textMainColor
        
        brTitleLbl.text = "Breath".localized
        brTitleLbl.textColor = .titleTextColor
        brValueLbl.textColor = .titleTextColor
        brTimeLbl.textColor = .textMainColor
        
        rowLbl.textColor = UIColor().hex("7987A2")
        rowLbl.text = "In_a_row".localized.lowercased()
        
        priceLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        priceLbl.textColor = UIColor().hex("7987A2")
        priceLbl.text = "Price".localized
        
        priceValueLbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        priceValueLbl.textColor = UIColor().hex("23314B")
        
        giveLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        giveLbl.textColor = UIColor().hex("7987A2")
        giveLbl.text = "Gives".localized
        
        giveValueLbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        giveValueLbl.textColor = UIColor().hex("23314B")
        
        
        
    }
}
