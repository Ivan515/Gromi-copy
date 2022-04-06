//
//  MainTreeView.swift
//  Gromi
//
//  Created by Ivan Apet on 20.10.21.
//

import UIKit
import KDCircularProgress
import SwiftGifOrigin

class MainTreeView: BaseNibView {
    
    @IBOutlet weak var bigCircleImgView: UIImageView!
    @IBOutlet weak var mainBackView: UIView!
    @IBOutlet weak var backAffirmationsView: UIView!
    @IBOutlet weak var backBreathView: UIView!
    @IBOutlet weak var affirmationsLbl: UILabel!
    @IBOutlet weak var breathLbl: UILabel!
    @IBOutlet weak var affirmationsValueLbl: UILabel!
    @IBOutlet weak var breathValueLbl: UILabel!
    @IBOutlet weak var affirmCheckIcon: UIImageView!
    @IBOutlet weak var breathCheckIcon: UIImageView!
    @IBOutlet weak var viewForAnimation: UIView!
    @IBOutlet weak var currentTaskLbl: UILabel!
    @IBOutlet weak var gifImageView: UIImageView!
    @IBOutlet weak var grwoNewBtn: UIButton!
    @IBOutlet weak var progressTask: KDCircularProgress! // start from 120, finish on 300
    @IBOutlet weak var actionBackView: UIView!
    @IBOutlet weak var greenCheck: UIImageView!
    @IBOutlet weak var title: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    
    @IBOutlet weak var tempAfBtn: UIButton!
    @IBOutlet weak var tempBrBtn: UIButton!
    
    
    @IBOutlet weak var progressAffirmation: KDCircularProgress!
    @IBOutlet weak var progressBreath: KDCircularProgress!
    
    
    @IBOutlet weak var oldBtns: UIView!
    @IBOutlet weak var newBtnsView: MainBtnsView!
    
    
    @IBOutlet weak var deadBtnsView: DeadBtnsView!
    
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnBotConstraint: NSLayoutConstraint!
    @IBOutlet weak var newBtnsBotConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var deadBtnsTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var oldBtnsBotConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var textTopConstraint: NSLayoutConstraint!
    
    
    private var isFirst = true
    
    var delegate: MainActivityDelegate?
    var deadBtnsDelegate: DeadBtnsViewDelegate? {
        didSet {
            deadBtnsView.delegate = deadBtnsDelegate
        }
    }
        
    private var taskModel: TaskModel!
    
    private var currentAffirmationCount = 0
    private var currentBreathCount = 0
    
    private let taskManager = TaskManager.shared
    private var currentImgURL: URL?
    
    private var isTrackerExp = false
    
    private var isFreeUserExpiriment = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    
        let affirmTap = UITapGestureRecognizer(target: self, action: #selector(affirmTapAction))
        progressAffirmation.addGestureRecognizer(affirmTap)
        
        let breathTap = UITapGestureRecognizer(target: self, action: #selector(breathTapAction))
        progressBreath.addGestureRecognizer(breathTap)
                
        gifImageView.makeRound()
        
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        configureProgressView(progressView: progressAffirmation, fillColor: #colorLiteral(red: 1, green: 0.434017539, blue: 0, alpha: 1))
        configureProgressView(progressView: progressBreath, fillColor: #colorLiteral(red: 0, green: 0.4710169435, blue: 1, alpha: 1))
        
        progressTask.startAngle = 90
        progressTask.progressThickness = 0.3
        progressTask.trackColor = .clear
        
        progressTask.progressColors = makeProgressColor()
//        progressTask.set(colors: UIColor("E778F9"), UIColor("20BCED")) //gradient
        progressTask.gradientRotateSpeed = 0.5
        progressTask.progressThickness = 0.3
        progressTask.glowMode = .noGlow
//        progressTask.glowMode = .reverse // gradient
        progressTask.roundedCorners = true
        
        
        actionBackView.configureBtnShadow(shadowRadius: 8)
        
        onReload()
        newBtnsView.delegate = delegate
        
        isFirst = false
    }
    
    @IBAction func taskActionAction(_ sender: Any) {
        delegate?.openTasks()
    }
    
    @IBAction func imageTapAction(_ sender: Any) {
        delegate?.openTaskDetails(model: taskModel)
    }
    
    @IBAction func growNewAction(_ sender: Any) {
        UIApplication.topViewController()?.tabBarController?.selectedIndex = 2
    }
    
    @IBAction func tempAfAction(_ sender: Any) {
        affirmTapAction()
    }
    
    @IBAction func tempBrAction(_ sender: Any) {
        breathTapAction()
    }
    
    func set(model: TaskModel?, isTrackerExp: Bool) {
        guard let model = model else {
            return
        }
        self.isTrackerExp = isTrackerExp
        taskModel = model
        
        let isComplete = model.isComplete
        
        if isComplete {
            UserDefaults.standard.remove(key: .lastTaskDate)
            let appDelegate = UIApplication.shared.delegate as! AppDelegate
            appDelegate.removePendingNotification(type: .deadReminder)
            appDelegate.removePendingNotification(type: .deadPush)
        }
        
        if model.id == 1000 {
            progressTask.glowMode = .forward
            progressTask.set(colors: UIColor("E778F9"), UIColor("20BCED")) //gradient
        } else {
            progressTask.glowMode = .noGlow
            progressTask.progressColors = makeProgressColor()
        }
        
        onReload()
        
        // tracker exp
        title.isHidden = isTrackerExp
        
//        affirmationsValueLbl.text = "\(model.availableAffirmationsPerDay)"
//        breathValueLbl.text = "\(model.availableBreathPerDay)"
        
        //no limits
        affirmationsValueLbl.text = "\(model.affiramtionsRepeatCount)"
        breathValueLbl.text = "\(model.breathRepeatCount)"
        
        currentTaskLbl.isHidden = false
        currentTaskLbl.text = model.treeModel!.name.localized
        
        isComplete ? completeState() : progressState()
        
        updateBlockedState()
        checkAffirmationProgress()
        checkBreathProgress()
        
        checkTaskName()

        // иногда происходит лишнее сохранение
        // это фикс
        if model.isDead {
            deadState()
            return
        }
        
        if model.isTreeDead() {
//        if true {
            deadState()
            if model.isDead == false {
                DatabaseManager.shared.saveIsDead(m: model)
                DatabaseManager.shared.saveDeadTask(model)
            }
            return
        }
        
        checkTaskStatus()
        updateTaskCount()
    }
    
    func onReload() {
        isFreeUserExpiriment = UserDefaults.standard.get(key: .isFreeUser) as? Bool ?? false
        oldBtns.isHidden = isFreeUserExpiriment
        newBtnsView.isHidden = !isFreeUserExpiriment
    }
    
    func updateTaskCount() {
        var count = taskModel.affiramtionsRepeatCount + taskModel.breathRepeatCount
        count -= UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        count -= UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        if count == 0 {
            newBtnsView.hideCount()
            return
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.newBtnsView.set(count: count)
        }
    }
    
    func updateBlockedState() {
        let completedAf = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let completedBr = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        let isAfBlocked = taskModel.checkAfTasksBlocked()
        let isBreathBlocked = taskModel.checkBreathTasksBlocked()
        var isNeedAlert = false
        
        if isAfBlocked == false, completedAf < taskModel.affiramtionsRepeatCount {
            UserDefaults.standard.remove(key: .affiramationTaskBlockDate)
            //когда задание разблокированно, ставим 0 на дневные задания (сбрасываем дневной прогресс)
            
            if let avAF = UserDefaults.standard.get(key: .availableAffirmationsTaskCount) as? Int,
               avAF == taskModel.availableAffirmationsPerDay {
                UserDefaults.standard.save(value: 0, key: .completedAffirmationInDay)
            }
        }
        
        if isBreathBlocked == false, completedBr < taskModel.breathRepeatCount {
            UserDefaults.standard.remove(key: .breathTaskBlockDate)
            //когда задание разблокированно, ставим 0 на дневные задания (сбрасываем дневной прогресс)
            if let avBR = UserDefaults.standard.get(key: .availableBreathTaskCount) as? Int,
               avBR == taskModel.availableBreathPerDay {
                UserDefaults.standard.save(value: 0, key: .completedBreathInDay)
            }
        }
    }
    
    // MARK: -
    // MARK: - States

    func completeState() {
        tempAfBtn.isHidden = true
        tempBrBtn.isHidden = true
        
        backBreathView.isHidden = true
        backAffirmationsView.isHidden = true
        
        greenCheck.isHidden = false
        
        progressBreath.isHidden = true
        progressAffirmation.isHidden = true
        
        grwoNewBtn.setTitleColor(.darkTextColor, for: .normal)
        grwoNewBtn.backgroundColor = .mainColor
//        grwoNewBtn.setTitleColor(.white, for: .normal)
        actionBackView.isHidden = false
        
        
        descrLbl.text = "CompletedDescription".localized
        
        UserDefaults.standard.remove(key: .lastTaskDate)
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        appDelegate.removePendingNotification(type: .deadReminder)
        appDelegate.removePendingNotification(type: .deadPush)
        
        // tracker exp
        title.isHidden = isTrackerExp
        descrLbl.isHidden = false
        
        newBtnsView.isHidden = true
        
        deadBtnsView.isHidden = true
    }
    
    func deadState() {
        tempAfBtn.isHidden = true
        tempBrBtn.isHidden = true
        
        backBreathView.isHidden = true
        backAffirmationsView.isHidden = true
        
        greenCheck.isHidden = true
        progressBreath.isHidden = true
        progressAffirmation.isHidden = true
        
        newBtnsView.isHidden = true
        
        gifImageView.image = R.image.deadTree()

        DispatchQueue.main.async {
            self.progressTask.animate(toAngle: 0, duration: 0.1, completion: nil)
//            self.progressTask.progress = 0
        }
        
        actionBackView.isHidden = true
        descrLbl.text = ""
        
        currentTaskLbl.isHidden = true
        title.text = "Tree_is_dead_one_line".localized
        
        deadBtnsView.isHidden = false
        
        delegate?.treeIsDead()
    }
    
    func progressState() {
        tempAfBtn.isHidden = true
        tempBrBtn.isHidden = true
        
        greenCheck.isHidden = true
        backBreathView.isHidden = false
        backAffirmationsView.isHidden = false
        
        actionBackView.isHidden = true
         
        progressBreath.isHidden = false
        progressAffirmation.isHidden = false
        
        title.text = "MainTitle".localized
        
        let isFreeUser = UserDefaults.standard.get(key: .isFreeUser) as? Bool ?? false
        descrLbl.text = isFreeUser ? "FreeDescr".localized : "MainTreeDesrText".localized
        
        
        newBtnsView.isHidden = !isFreeUserExpiriment
        oldBtns.isHidden = isFreeUserExpiriment
        
        deadBtnsView.isHidden = true
    }
    
    func rectExpState() {
        tempAfBtn.isHidden = true
        tempBrBtn.isHidden = true
        
        backBreathView.isHidden = true
        backAffirmationsView.isHidden = true
        
        currentTaskLbl.isHidden = true
        descrLbl.isHidden = true
        greenCheck.isHidden = true
    }
    
    // MARK: -
    // MARK: -
    
    func checkTaskName() {
        let affirmFileName = UserDefaults.standard.get(key: .selectedAffirmationFileName) as? String
        let afModel = Affirmations_Array.first(where: {$0.fileName.rawValue == affirmFileName})
        
    }
    

    func configureProgressView(progressView: KDCircularProgress, fillColor: UIColor) {
        progressView.backgroundColor = .clear
        progressView.startAngle = -90
        progressView.progressThickness = 0.4
        progressView.trackThickness = 0.9
        progressView.clockwise = true
        progressView.gradientRotateSpeed = 0
        progressView.roundedCorners = true
        progressView.glowMode = .forward
        progressView.glowAmount = 0.0
        progressView.set(colors: fillColor)
        progressView.trackColor = .clear
    }
   
    @objc func affirmTapAction() {
        delegate?.openAffirmationTask(isOnboard: false)
    }
    
    @objc func breathTapAction() {
        delegate?.openBreathTask(isOnboard: false)
    }
    
    @objc func progressChangedAction() {
        checkTaskName()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.checkAffirmationProgress()
            self.checkBreathProgress()
            
            // если кружки не заполнены - не обновлять гифку
            if let complAF = UserDefaults.standard.get(key: .completedAffirmationInDay) as? Int,
               let complBR = UserDefaults.standard.get(key: .completedBreathInDay) as? Int {
                 if complAF < self.taskModel.availableAffirmationsPerDay ||
                    complBR < self.taskModel.availableBreathPerDay {
                    return
                }
            }
            
            self.checkTaskStatus()
        }
    }
    
    func reloadAffirmationName() {
        checkTaskName()
    }
}

extension MainTreeView {
    func configure() {
        backgroundColor = .mainColor
        
        deadBtnsView.isHidden = true
        
        tempAfBtn.setTitle("", for: .normal)
        tempBrBtn.setTitle("", for: .normal)
        
        currentTaskLbl.text = ""
        greenCheck.isHidden = true

        affirmationsValueLbl.text = "-"
        breathValueLbl.text = "-"
        
        mainBackView.backgroundColor = .mainColor
        
        affirmationsLbl.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        affirmationsLbl.textColor = .textMainColor
        
        breathLbl.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        breathLbl.textColor = .textMainColor
       

        viewForAnimation.backgroundColor = UIColor.white.withAlphaComponent(0.6)
        viewForAnimation.makeRound()
        viewForAnimation.layer.borderWidth = 1
        viewForAnimation.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        currentTaskLbl.textColor = .darkTextColor
        currentTaskLbl.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
        
        affirmCheckIcon.isHidden = true
        breathCheckIcon.isHidden = true
        
        actionBackView.baseConfig()
        grwoNewBtn.mainConfig(title: "Grow_new".localized)
        
        title.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        title.textColor = UIColor().hex("23314B")
        title.text = "MainTitle".localized
        
        actionBackView.isHidden = true
        
        descrLbl.textColor = UIColor().hex("7987A2")
        let isFreeUser = UserDefaults.standard.get(key: .isFreeUser) as? Bool ?? false
        descrLbl.text = isFreeUser ? "FreeDescr".localized : "MainTreeDesrText".localized
        
        topConstraint.constant = SCREEN_SIZE.height > 700 ? 137 : 103
        viewTopConstraint.constant = SCREEN_SIZE.height > 700 ?  210 : 135
        btnBotConstraint.constant = UIDevice.current.hasNotch ? 124 : 80
        newBtnsBotConstraint.constant = SCREEN_SIZE.height > 700 ? 131 : 60
        
        deadBtnsTopConstraint.constant = SCREEN_SIZE.height > 700 ? -25 : -20
        oldBtnsBotConstraint.constant = SCREEN_SIZE.height > 700 ? -5 : 10
        
        textTopConstraint.constant = SCREEN_SIZE.height > 700 ? 16 : 0
        
        
        deadBtnsView.backgroundColor = .clear
    }
    
    func configureTexts() {
        affirmationsLbl.text = "Affirmations".localized
        breathLbl.text = "Breath".localized
        title.text = "MainTitle".localized
        grwoNewBtn.setTitle("Grow_new".localized, for: .normal)
        deadBtnsView.configure()
        newBtnsView.updateText()
    }
    
    func makeProgressColor() -> [UIColor] {
        if let subscription = UserDefaults.standard.get(key: .premium) as? Bool, subscription {
            return [UIColor("148ADF"), UIColor("06D2DF")]
        }
        return [UIColor().hex("34C759")]
    }
}


extension MainTreeView {
    func checkAffirmationProgress() {
        progressAffirmation.isHidden = false //true - когда заполняется полностью
        
        if let completedAffirmValue = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int {
//            let completedInDay = UserDefaults.standard.get(key: .completedAffirmationInDay) as? Int ?? 0
            let completedInDay = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
            currentAffirmationCount = completedAffirmValue
            if currentAffirmationCount == 0 {
                // задание не выполнялось
                UIView.transition(with: self.affirmCheckIcon, duration: 0.4,
                                  options: .transitionFlipFromTop,
                                  animations: {
                    self.affirmCheckIcon.isHidden = true
                })
                progressAffirmation.animate(toAngle: 0, duration: 1, completion: nil)
                return
            }
            
            // задания на день выполненны, круг полный
            let afBlDate = UserDefaults.standard.get(key: .affiramationTaskBlockDate) as? Date ?? nil
            //            if completedInDay >= taskModel.availableAffirmationsPerDay, afBlDate != nil {
            if completedInDay >= taskModel.affiramtionsRepeatCount, afBlDate != nil {

                affirmationsValueLbl.text = ""
                if affirmCheckIcon.isHidden == false {
                    //чтобы не перерисовываелся
                    return
                }
                progressAffirmation.animate(toAngle: 360, duration: 1) { (_) in
                    UIView.transition(with: self.affirmCheckIcon, duration: 0.4,
                                      options: .transitionFlipFromTop,
                                      animations: {
                        self.affirmCheckIcon.isHidden = false
                    })
                    DispatchQueue.main.async {
                        self.tempAfBtn.isHidden = false
                        self.progressAffirmation.isHidden = true
                        self.progressAffirmation.animate(toAngle: 0, duration: 0, completion: nil)
                    }
                 }
                return
            }
            
            // когда все выполенно (должна стоять именно на этом месте)
            if completedAffirmValue >= taskModel.affiramtionsRepeatCount {
                affirmationsValueLbl.text = ""
                if affirmCheckIcon.isHidden == false {
                    //чтобы не перерисовываелся
                    return
                }
                progressAffirmation.animate(toAngle: 360, duration: 1) { (_) in
                    UIView.transition(with: self.affirmCheckIcon, duration: 0.4,
                                      options: .transitionFlipFromTop,
                                      animations: {
                        self.affirmCheckIcon.isHidden = false
                    })
                    
                     DispatchQueue.main.async {
                         self.tempAfBtn.isHidden = false
                         self.progressAffirmation.isHidden = true
                         self.progressAffirmation.animate(toAngle: 0, duration: 0, completion: nil)
                     }
                }
                return
            }
            
//            let progress: Double = Double(completedInDay)/Double(taskModel.availableAffirmationsPerDay)
            let progress: Double = Double(completedInDay)/Double(taskModel.affiramtionsRepeatCount)
            
            let value = 360 * progress
            affirmCheckIcon.isHidden = value == 0
            self.affirmCheckIcon.isHidden = true
            progressAffirmation.animate(toAngle: value, duration: 1) { (_) in
                //count of left tasks
            }
//            let a = taskModel.availableAffirmationsPerDay
            let a = taskModel.affiramtionsRepeatCount
            let afTaskValue = a - completedInDay
            affirmationsValueLbl.text = "\(afTaskValue)"
//            progressAffirmation.progress = progress
            return
        }
        
        progressAffirmation.progress = 0
    }
    
    func checkBreathProgress() {
        if let breathValue = UserDefaults.standard.get(key: .taskCountBreath) as? Int {
//            let completedBreathInDay = UserDefaults.standard.get(key: .completedBreathInDay) as? Int ?? 0
            let completedBreathInDay = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
            currentBreathCount = breathValue
            if currentBreathCount == 0 {
                UIView.transition(with: self.breathCheckIcon, duration: 0.4,
                                  options: .transitionFlipFromTop,
                                  animations: {
                    self.breathCheckIcon.isHidden = true
                })
                progressBreath.animate(toAngle: 0, duration: 1, completion: nil)
                return
            }
            
            let brBlDate = UserDefaults.standard.get(key: .breathTaskBlockDate) as? Date ?? nil
//            if completedBreathInDay >= taskModel.availableBreathPerDay, brBlDate != nil {
            if completedBreathInDay >= taskModel.breathRepeatCount, brBlDate != nil {
                breathValueLbl.text = ""
                if breathCheckIcon.isHidden == false {
                    //чтобы не перерисовываелся
                    return
                }
                progressBreath.animate(toAngle: 360, duration: 1) { (_) in
                    UIView.transition(with: self.breathCheckIcon, duration: 0.4,
                                      options: .transitionFlipFromTop,
                                      animations: {
                        self.breathCheckIcon.isHidden = false
                    })
                    DispatchQueue.main.async {
                        self.tempBrBtn.isHidden = false
                        self.progressBreath.isHidden = true
                        self.progressBreath.animate(toAngle: 0, duration: 0, completion: nil)
                    }
                }
                return
            }
            
            // когда все выполенно (должна стоять именно на этом месте)
            if breathValue >= taskModel.breathRepeatCount {
                breathValueLbl.text = ""
                if breathCheckIcon.isHidden == false {
                    //чтобы не перерисовываелся
                    return
                }
                progressBreath.animate(toAngle: 360, duration: 1) { (_) in
                    UIView.transition(with: self.breathCheckIcon, duration: 0.4,
                                      options: .transitionFlipFromTop,
                                      animations: {
                        self.breathCheckIcon.isHidden = false
                    })
                    DispatchQueue.main.async {
                        self.tempBrBtn.isHidden = false
                        self.progressBreath.isHidden = true
                        self.progressBreath.animate(toAngle: 0, duration: 0, completion: nil)
                    }
                }
                return
            }
            
//            let progress: Double = Double(completedBreathInDay) / Double(taskModel.availableBreathPerDay)
            let progress: Double = Double(completedBreathInDay) / Double(taskModel.breathRepeatCount)
            let value = 360 * progress
            breathCheckIcon.isHidden = value == 0
            self.breathValueLbl.isHidden = false
            self.breathCheckIcon.isHidden = true
            progressBreath.animate(toAngle: value, duration: 1) { (_) in
                //count of left tasks
            }
//            let breathTaskValue = taskModel.availableBreathPerDay - completedBreathInDay
            let breathTaskValue = taskModel.breathRepeatCount - completedBreathInDay
            breathValueLbl.text = "\(breathTaskValue)"
//            progressBreath.progress = progress
            return
        }
         
        progressBreath.progress = 0
    }
    
    // MARK: -
    // MARK: - Всё про гифки
    
    func checkTaskStatus() {
        guard let localTaskObj = taskModel, // здесь гифки почему то не работают
        let taskForGifs = AllTasksArray.first(where: {$0.id == taskModel.id}) else {return}
        
        let gifsArr = taskManager.getGifs(model: taskForGifs, allTasksCount: localTaskObj.getAllTaskCount())
        let currentStage = taskManager.getCurrentStage(model: localTaskObj)
        print("\n\n\n\n")
        print(gifsArr)
        print("\n\n\n\n*******\nCURRENT STAGE \(currentStage)\n*******\n\n")
        let percent = taskManager.getPercentOfTask(model: localTaskObj)
//        currentTaskDescrLbl.text = "\(Int((percent * 100).rounded()))%"
        
        progressTask.startAngle = 90
        let ag: Double = 360
        let angle = ag * percent
        progressTask.animate(toAngle: angle, duration: 0.3, completion: nil)
        
        if gifsArr.last == currentImgURL {
            gifImageView.image = UIImage.gif(url: gifsArr.last!!.absoluteString)
            return
        }
        
        if gifsArr.count == 3 { // 3 гифки только у выращенного
//            UIApplication.topViewController()?.disableAllTabbarItems()
            let vc = (UIApplication.shared.delegate as! AppDelegate).window?.rootViewController?.children[0].children.first
            vc?.disableAllTabbarItems()
        }

        for (index, m) in gifsArr.enumerated() {
            currentImgURL = m
            // это растущая гифка
            if index == 0 {
                self.gifImageView.image = UIImage.gif(url: m!.absoluteString)
            }
            
            // это растущая гифка или если их 3 в массиве - fin гифка
            if index == 1 {
                let i = currentStage == 0 ? 0 : currentStage - 1
                let ping = localTaskObj.treeModel?.growDurations[i] ?? 1
                DispatchQueue.main.asyncAfter(deadline: .now() + ping) {
                    self.gifImageView.image = UIImage.gif(url: m!.absoluteString)
                    if gifsArr.count != 3 {return}
                    
                    //Последняя idle гифка
                    let lastPing = localTaskObj.treeModel?.growDurations.last ?? 1
                    DispatchQueue.main.asyncAfter(deadline: .now() + lastPing) {
                        self.lastImgAction(url: gifsArr.last!!)
                    }
                }
            }
        }
    }
    
    func lastImgAction(url: URL) {
        self.gifImageView.image = UIImage.gif(url: url.absoluteString)
        //здесь изменения статуса и открытие Congratulations
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.completeState()
            NotificationCenter.default.post(name: .showTaskComplete, object: nil)
        }
    }
}
