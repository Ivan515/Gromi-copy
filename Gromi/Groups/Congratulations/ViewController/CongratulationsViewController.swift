//
//  CongratulationsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 23.03.21.
//

import UIKit

class CongratulationsViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var daysCountLbl: UILabel!
    @IBOutlet weak var treeImgView: UIImageView!
    @IBOutlet weak var botSeparator: UIView!
    
    @IBOutlet weak var topSeparator: UIView!
    @IBOutlet weak var daysView: UIView!
    
    @IBOutlet weak var affirmView: CongratsStatView!
    @IBOutlet weak var breathView: CongratsStatView!
    @IBOutlet weak var seedsView: CongratsStatView!
    
    @IBOutlet weak var actionBtn: UIButton!
    
    @IBOutlet weak var offerImg: UIImageView!
    
    private var model: TaskModel!
    var isOnboard = true

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        AnalyticsManager.shared.logEvent(name: "Trees", properties: ["\(model.treeModel?.name ?? "")": "Finished"]) //Analytycs#
        if model.id == 2 {
            let isFree = UserDefaults.standard.get(key: .isFreeUser) as? Bool ?? false
            AnalyticsManager.shared.logEvent(name: "PushistaFinished", properties: ["IsUserFreeForAction": "\(isFree)"]) //Analytycs#
        }
        enableTabbarItems()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        NotificationCenter.default.post(name: .taskIsDone, object: nil)
        enableTabbarItems()
    }
    
    @IBAction func closeAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func profileAction(_ sender: Any) {
        if isOnboard {
            UserDefaults.standard.save(value: false, key: .firstCongratulations)
            AnalyticsManager.shared.logEvent(name: "Tutorial", properties: ["Congratulations": "Ok"]) //Analytycs#
        }
        dismiss(animated: true) {
            UIApplication.topViewController()?.tabBarController?.selectedIndex = 2
        }
    }
    
    func set(model: TaskModel) {
        self.model = model
    }

}

extension CongratulationsViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        mainView.backgroundColor = .mainColor
        mainView.makeCorners(radius: 18)
        mainView.layer.borderWidth = 1
        mainView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        mainView.makeShadow(shadowColor: UIColor().hex("3E4857").withAlphaComponent(0.21))
        
//        topSeparator.makeShadow(shadowColor: UIColor().hex("3E4857"))
        topSeparator.makeSmallShadowOnBottom(shadowColor: UIColor().hex("3E4857"))
        
        titleLbl.configure(config: .viewControllerTitle)
        descrLbl.configure(config: .descr)
        
        treeImgView.makeRound()
//        treeImgView.image = R.image.onboardTree3()
        
        botSeparator.backgroundColor = UIColor().hex("3C3C43").withAlphaComponent(0.36)
        
        affirmView.set(mode: .affirm, timesCount: 60)
        breathView.set(mode: .breath, timesCount: 20)
        seedsView.set(mode: .seeds, timesCount: 14)
        
        titleLbl.text = "Congratulations".localized

        actionBtn.setTitle("Go_to_profile".localized, for: .normal)
        
        setWithModel()
    }
    
    func setWithModel() {
        daysCountLbl.text = model.getDaysString()
        treeImgView.image = UIImage(named: model.treeModel?.completedImgName ?? "")
        
        let affirmSeconds = UserDefaults.standard.get(key: .affirmationsTaskSeconds) as? Int ?? 0
        var mins = affirmSeconds.secondsToINTMinutesSeconds().0
        mins = mins > 0 ? mins : 1
        affirmView.set(mode: .affirm, timesCount: model.affiramtionsRepeatCount)
            
        let breathSeconds = UserDefaults.standard.get(key: .breathTaskSeconds) as? Int ?? 0
        var bMins = breathSeconds.secondsToINTMinutesSeconds().0
        bMins = bMins > 0 ? bMins : 1
        breathView.set(mode: .breath, timesCount: model.breathRepeatCount)
        
        seedsView.set(mode: .seeds, timesCount: model.seedsRewardCount)
        
        descrLbl.text = ""
        
        let attrs1 = [NSAttributedString.Key.foregroundColor : UIColor.textMainColor]
        let attrs2 = [NSAttributedString.Key.foregroundColor : UIColor.breathColor]
        
        let attributedString1 = NSMutableAttributedString(string: "You_grew_a_tree".localized, attributes:attrs1)
        let attributedString2 = NSMutableAttributedString(string: " \(model.treeModel!.name.localized)", attributes:attrs2)
        
        attributedString1.append(attributedString2)
        
        descrLbl.attributedText = attributedString1
        descrLbl.changeFont(ofText: "\(model.treeModel!.name.localized)", with: UIFont.systemFont(ofSize: 15, weight: .bold))
        
        DatabaseManager.shared.saveCompletedTask(model)
        if DatabaseManager.shared.getAllCompletedTasks().count > 1 { // не нужно собирать семна для 1го дерева
            let currentSeeds = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
            UserDefaults.standard.save(value: currentSeeds + model.seedsRewardCount, key: .seedsCount)
            let inDayValue = UserDefaults.standard.get(key: .seedsInDay) as? Int ?? 0
            UserDefaults.standard.save(value: inDayValue + model.seedsRewardCount, key: .seedsInDay)
        }
        
        if DatabaseManager.shared.getAllCompletedTasks().count == 1 {
            UserDefaults.standard.save(value: Date(), key: .firstCompletedTreeDate)
        }
        
        offerImg.isHidden = model.id != 1000
        treeImgView.isHidden = model.id == 1000
        offerImg.image = R.image.palmiraIc()
    }
}
