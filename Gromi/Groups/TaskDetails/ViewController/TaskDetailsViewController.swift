//
//  TaskDetailsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 24.02.21.
//

import UIKit

class TaskDetailsViewController: UIViewController {

    @IBOutlet weak var actionBackView: UIView!
    
    @IBOutlet weak var taskBackView: UIView!
    @IBOutlet weak var affirmBackView: UIView!
    @IBOutlet weak var breathBackView: UIView!
    
    @IBOutlet weak var taskMainView: UIView!
    @IBOutlet weak var affirmMainView: UIView!
    @IBOutlet weak var breathMainView: UIView!
    
    @IBOutlet weak var actionBtn: UIButton!
    
    @IBOutlet weak var treeNameLbl: UILabel!
    @IBOutlet weak var affirmDotView: UIView!
    @IBOutlet weak var affirmLbl: UILabel!
    @IBOutlet weak var affirmCountLbl: UILabel!
    @IBOutlet weak var affirmDescrLbl: UILabel!
    @IBOutlet weak var breathDotView: UIView!
    @IBOutlet weak var breathLbl: UILabel!
    @IBOutlet weak var breathCountLbl: UILabel!
    @IBOutlet weak var breathDescrLbl: UILabel!
    
    @IBOutlet weak var gifImgView: UIImageView!
    
    @IBOutlet weak var circleImg: UIImageView!
    
    @IBOutlet weak var costLbl: UILabel!
    @IBOutlet weak var costCircleView: UIView!
    @IBOutlet weak var costSeedsLbl: UILabel!
    
    @IBOutlet weak var daysLbl: UILabel!
    @IBOutlet weak var inarowLbl: UILabel!
    
    @IBOutlet weak var priceTxtLbl: UILabel!
    @IBOutlet weak var givesTxtLbl: UILabel!
    @IBOutlet weak var givesValueLbl: UILabel!
    @IBOutlet weak var givesSeedsLbl: UILabel!
    @IBOutlet weak var givesRoundView: UIView!
    
    @IBOutlet weak var perDayMainView: UIView!
    
    @IBOutlet weak var taskDetailsBackView: UIView!
    @IBOutlet weak var taskDetailsMainView: UIView!
    @IBOutlet weak var taskDetailsCountLbl: UILabel!
    @IBOutlet weak var taskDetailsDescrLbl: UILabel!
    
    @IBOutlet weak var specialOfferImg: UIImageView!
    
    
    @IBOutlet weak var topViewHeightConstraint: NSLayoutConstraint! // 73 - 97
    @IBOutlet weak var bigImgWidthConstraint: NSLayoutConstraint! //292 - 202
    @IBOutlet weak var topConstraint: NSLayoutConstraint! // 15 - 0
    
    private var isFirst = true
    var model: TaskModel!
    var isCompleted = false
    var isOnboard = false
    
    var isNeedTabAfterClose = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        configureModel()
//        navigationController?.setNavigationBarHidden(isOnboard, animated: false)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tabBarController?.setTabBar(hidden: true) 
        navigationController?.setNavigationBarHidden(isOnboard, animated: false)
    }
    
    override func viewDidLayoutSubviews() {
        if isFirst == false {return}
        actionBackView.configureBtnShadow(shadowRadius: 8)
//        actionBackView.configureShadow()
        
        taskBackView.configureSmallShadow(blackOpacity: 0.7)
        affirmBackView.configureSmallShadow(blackOpacity: 0.7)
        breathBackView.configureSmallShadow(blackOpacity: 0.7)
        taskDetailsBackView.configureSmallShadow(blackOpacity: 0.7)
        view.layoutIfNeeded()
        isFirst = false
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if isNeedTabAfterClose {
            tabBarController?.setTabBar(hidden: false)
        }
    }
    
    func set(model: TaskModel) {
        self.model = model
    }
    
    func configureModel() {
        gifImgView.image = isCompleted ? UIImage(named: model.treeModel?.completedImgName ?? "") :
            UIImage(named: model.treeModel?.mainImgName ?? "")
        treeNameLbl.text = model.treeModel?.name.localized
        
        daysLbl.text = model.daysString()
        
//        affirmCountLbl.text = "\(model.availableAffirmationsPerDay)"
//        breathCountLbl.text = "\(model.availableBreathPerDay)"
        affirmCountLbl.text = "\(model.affiramtionsRepeatCount)"
        breathCountLbl.text = "\(model.breathRepeatCount)"
        
        circleImg.image = R.image.circleForDetails()//isCompleted ? R.image.greenCircle() : R.image.circle()
        
        let btnTitle = isCompleted ? "Grow_again".localized : "Growth".localized
        actionBtn.setTitle(btnTitle, for: .normal)
        
        if isOnboard {
            actionBtn.backgroundColor = UIColor().hex("007AFF")
        }
        
        topConstraint.constant = SCREEN_SIZE.height > 700 ? 15 : 0
         
        bigImgWidthConstraint.constant = SCREEN_SIZE.height > 700 ? 292 : 242
        gifImgView.layoutIfNeeded()
        gifImgView.makeRound()
        
        costLbl.text = "\(model.treeCost)"
        givesValueLbl.text = "\(model.seedsRewardCount)"
        
//        affirmDescrLbl.text = makeTimeString(count: model.availableAffirmationsPerDay)
//        breathDescrLbl.text = makeTimeString(count: model.availableBreathPerDay)
        
        affirmDescrLbl.text = makeTimeString(count: model.affiramtionsRepeatCount)//"Times".localized.lowercased()
        breathDescrLbl.text = makeTimeString(count: model.breathRepeatCount)
        //"Times".localized.lowercased()//makeTimeString(count: model.breathRepeatCount)
        
        if isOnboard, SCREEN_SIZE.height <= 700 {
            topConstraint.constant = 25
        }
        
        if isOnboard, SCREEN_SIZE.height > 700 {
            topConstraint.constant = 55
        }
        
        perDayMainView.isHidden = true
        
        specialOfferImg.isHidden = model.id != 1000
        specialOfferImg.image = R.image.palmiraIc()
    }
    
    func configureTaskDetails() {
        taskDetailsBackView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
        taskDetailsMainView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
        
        
        
        taskDetailsCountLbl.font = UIFont.systemFont(ofSize: 36, weight: .light)
        taskDetailsCountLbl.textColor = UIColor("3E4857")
        let c = model.affiramtionsRepeatCount + model.breathRepeatCount
        taskDetailsCountLbl.text = "\(c)"
        
        taskDetailsDescrLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        taskDetailsDescrLbl.textColor = UIColor("7987A2")
        taskDetailsDescrLbl.text = "TaskCount".localized
    }
    
    func makeTimeString(count: Int) -> String {
        var res = ""
        if count == 1 {
            if UserDefaults.standard.get(key: .appLanguage) as? String == "en" {
                return "Time".lowercased()
            }
            return "раз"
        }
        if count > 1, count < 5 {
            res = "Timess".localized.lowercased()
        } else {
            res = "Times".localized.lowercased()
        }
        return res
    }
    
    @IBAction func growNewAction(_ sender: Any) {
        let currentSeeds = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        if model.treeCost > currentSeeds {
            showNoSeedsAlert()
            return
        }
        if DatabaseManager.shared.getInProgressTask()?.isTreeDead() ?? true {
            // если нет дерева или он засохло
            grow()
            return
        }
        let alert = alert(title: "Are_you_sure".localized, message: "Change_tree_desr".localized)
        alert.addAction(UIAlertAction(title: "No".localized, style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "Yes".localized, style: .default, handler: { _ in
            self.grow()
        }))
        present(alert, animated: true, completion: nil)
    }
    
    func grow() {
        let currentSeeds = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        AnalyticsManager.shared.logEvent(name: "Trees", properties: ["\(model.treeModel?.name ?? "")": "Started"]) //Analytycs#
        DatabaseManager.shared.saveInpProgress(task: model)
        
        //сбрасываем текущий прогресс
        UserDefaults.standard.save(value: 0, key: .completedAffirmationInDay)
        UserDefaults.standard.save(value: 0, key: .completedBreathInDay)
        UserDefaults.standard.save(value: 0, key: .taskCountAffirmations)
        UserDefaults.standard.save(value: 0, key: .taskCountBreath)
        UserDefaults.standard.save(value: 0, key: .affirmationsTaskSeconds)
        UserDefaults.standard.save(value: 0, key: .breathTaskSeconds)
        
        UserDefaults.standard.remove(key: .affirmationLastTaskDate)
        UserDefaults.standard.remove(key: .breathLastTaskDate)
        UserDefaults.standard.remove(key: .affiramationTaskBlockDate)
        UserDefaults.standard.remove(key: .breathTaskBlockDate)
        UserDefaults.standard.remove(key: .currentGifStage)
        
        //устанавливаем ограничение на задание
        UserDefaults.standard.save(value: model.availableAffirmationsPerDay, key: .availableAffirmationsTaskCount)
        UserDefaults.standard.save(value: model.availableBreathPerDay, key: .availableBreathTaskCount)
        
        //тратим семки
        UserDefaults.standard.save(value: currentSeeds - model.treeCost, key: .seedsCount)
        
        UserDefaults.standard.save(value: Date(), key: .lastTaskDate)
        
        NotificationCenter.default.post(name: .seedsUpdate, object: nil)
        
        TaskManager.shared.configureNewTreeReminderPush(model: model)
        
        if self.isOnboard {
            UserDefaults.standard.save(value: true, key: .isOnboardingDone)
            AnalyticsManager.shared.logEvent(name: "Onboarding", properties: ["finished":"1"]) //Analytycs#
            AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["Onboarding":"Show"]) //Analytycs#
            openPaywall()
            return
        }
        NotificationCenter.default.post(name: .progressBreathChanged, object: nil) // для обновления
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
//            let mainVC = self.tabBarController?.children.first?.children.first as? MainViewController
//            mainVC?.isNeedToCheckProgress = true
            UIApplication.topViewController()?.tabBarController?.setTabBar(hidden: false)
            self.navigationController?.popToRootViewController(animated: true)
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.checkForRateUs()
                UIApplication.topViewController()?.tabBarController?.selectedIndex = 0
            }
        }
    }
    
    func checkForRateUs() {
        if let _ = UserDefaults.standard.get(key: .rateUsShowed) as? Bool {
            return
        }
        let countOfGrowed = DatabaseManager.shared.getAllCompletedTasks().count
        if countOfGrowed > 0 {
            NotificationCenter.default.post(name: .rateUs, object: nil)
        }
    }
    
    func showNoSeedsAlert() {
//        let alert = UIAlertController(title: "Not_enough_seeds".localized, message: "Choose_another".localized, preferredStyle: .alert)
//        alert.view.subviews.first?.subviews.first?.subviews.first?.backgroundColor = UIColor().hex("E3EDF7")
//
//        alert.addAction(UIAlertAction(title: "Ok".localized, style: .default, handler: nil))
//        present(alert, animated: true, completion: nil)
        
        let vc = NoSeedsViewController()
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true)
    }
}

extension TaskDetailsViewController {
    func configure() {
        view.backgroundColor = .mainColor
        actionBackView.baseConfig()
        actionBtn.activeConfig(title: "Growth".localized)
        
        taskBackView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        taskMainView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        
        affirmBackView.customCorners(corners: [.layerMinXMaxYCorner])
        affirmMainView.customCorners(corners: [.layerMinXMaxYCorner])
        
        breathBackView.customCorners(corners: [.layerMaxXMaxYCorner])
        breathMainView.customCorners(corners: [.layerMaxXMaxYCorner])
        
        configureLbls()
        
        let isFree = UserDefaults.standard.get(key: .isFreeUser) as? Bool ?? false
        breathBackView.isHidden = isFree
        affirmBackView.isHidden = isFree
        taskDetailsBackView.isHidden = !isFree
        
        if isFree { configureTaskDetails() }
    }
    
    func configureLbls() {
        affirmLbl.text = "Affirmations".localized
        breathLbl.text = "Breath".localized
       
        affirmLbl.textColor = .titleTextColor
        breathLbl.textColor = .titleTextColor
        
        affirmCountLbl.textColor = .titleTextColor
        breathCountLbl.textColor = .titleTextColor
        
        affirmDescrLbl.textColor = .textMainColor
        breathDescrLbl.textColor = .textMainColor
        
        affirmDotView.baseConfig(isRound: true)
        affirmDotView.backgroundColor = .affirmationsColor
        
        breathDotView.baseConfig(isRound: true)
        breathDotView.backgroundColor = .breathColor
        
        gifImgView.makeRound()
        gifImgView.backgroundColor = .white
        
        costLbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        costLbl.textColor = UIColor().hex("23314B")
        
        costSeedsLbl.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        costSeedsLbl.textColor = UIColor().hex("7987A2")
        costSeedsLbl.text = "Seedss".localized.lowercased()
        
        inarowLbl.textColor = UIColor().hex("7987A2")
        
        inarowLbl.text = "In_a_row".localized.lowercased()
        
        priceTxtLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        priceTxtLbl.textColor = UIColor().hex("7987A2")
        priceTxtLbl.text = "Price".localized
        
        givesTxtLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        givesTxtLbl.textColor = UIColor().hex("7987A2")
        givesTxtLbl.text = "Gives".localized
        
        givesValueLbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        givesValueLbl.textColor = UIColor().hex("23314B")
        
        givesSeedsLbl.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        givesSeedsLbl.textColor = UIColor().hex("7987A2")
        givesSeedsLbl.text = "SeedssInDay".localized.lowercased()
        

        givesRoundView.backgroundColor = .clear
        
        costCircleView.backgroundColor = .clear
    }
}

extension TaskDetailsViewController {
    func openPaywall() {
        let vc = PaywallViewController()
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overFullScreen
        vc.isOnboard = true
        present(vc, animated: true)
    }
}


