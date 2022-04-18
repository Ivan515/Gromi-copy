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
    @IBOutlet weak var viewForAnimation: UIView!
    @IBOutlet weak var currentTaskLbl: UILabel!
    @IBOutlet weak var gifImageView: UIImageView!
    @IBOutlet weak var grwoNewBtn: UIButton!
    @IBOutlet weak var progressTask: KDCircularProgress! // start from 120, finish on 300
    @IBOutlet weak var actionBackView: UIView!
    @IBOutlet weak var greenCheck: UIImageView!
    @IBOutlet weak var title: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    
    @IBOutlet weak var newBtnsView: MainBtnsView!
    
    
    @IBOutlet weak var deadBtnsView: DeadBtnsView!
    
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnBotConstraint: NSLayoutConstraint!
    @IBOutlet weak var newBtnsBotConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var deadBtnsTopConstraint: NSLayoutConstraint!
    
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
    
        gifImageView.makeRound()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        
        progressTask.startAngle = 90
        progressTask.progressThickness = 0.3
        progressTask.trackColor = .clear
        
        progressTask.progressColors = makeProgressColor()
        progressTask.gradientRotateSpeed = 0.5
        progressTask.progressThickness = 0.3
        progressTask.glowMode = .noGlow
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
        newBtnsView.isHidden = false// !isFreeUserExpiriment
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
        greenCheck.isHidden = false
        grwoNewBtn.setTitleColor(.darkTextColor, for: .normal)
        grwoNewBtn.backgroundColor = .mainColor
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
       greenCheck.isHidden = true
        
        newBtnsView.isHidden = true
        
        gifImageView.image = R.image.deadTree()

        DispatchQueue.main.async {
            self.progressTask.animate(toAngle: 0, duration: 0.1, completion: nil)
        }
        
        actionBackView.isHidden = true
        descrLbl.text = ""
        
        currentTaskLbl.isHidden = true
        title.text = "Tree_is_dead_one_line".localized
        
        deadBtnsView.isHidden = false
        
        delegate?.treeIsDead()
    }
    
    func progressState() {
        greenCheck.isHidden = true
        actionBackView.isHidden = true
        title.text = "MainTitle".localized
        descrLbl.text = "FreeDescr".localized
        newBtnsView.isHidden = false
        deadBtnsView.isHidden = true
    }
    
    func rectExpState() {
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
        currentTaskLbl.text = ""
        greenCheck.isHidden = true

        mainBackView.backgroundColor = .mainColor
        viewForAnimation.backgroundColor = UIColor.white.withAlphaComponent(0.6)
        viewForAnimation.makeRound()
        viewForAnimation.layer.borderWidth = 1
        viewForAnimation.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        currentTaskLbl.textColor = .darkTextColor
        currentTaskLbl.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
        actionBackView.baseConfig()
        grwoNewBtn.mainConfig(title: "Grow_new".localized)
        
        title.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        title.textColor = UIColor().hex("23314B")
        title.text = "MainTitle".localized
        
        actionBackView.isHidden = true
        
        descrLbl.textColor = UIColor().hex("7987A2")

        descrLbl.text = "FreeDescr".localized
        
        topConstraint.constant = SCREEN_SIZE.height > 700 ? 137 : 103
        viewTopConstraint.constant = SCREEN_SIZE.height > 700 ?  210 : 135
        btnBotConstraint.constant = UIDevice.current.hasNotch ? 124 : 80
        newBtnsBotConstraint.constant = SCREEN_SIZE.height > 700 ? 131 : 60
        
        deadBtnsTopConstraint.constant = SCREEN_SIZE.height > 700 ? -25 : -20
        
        textTopConstraint.constant = SCREEN_SIZE.height > 700 ? 16 : 0
        deadBtnsView.backgroundColor = .clear
    }
    
    func configureTexts() {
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
        if let completedAffirmValue = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int {
            let completedInDay = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
            currentAffirmationCount = completedAffirmValue
            if currentAffirmationCount == 0 {
                // задание не выполнялось
                return
            }
            
            // задания на день выполненны, круг полный
            let afBlDate = UserDefaults.standard.get(key: .affiramationTaskBlockDate) as? Date ?? nil
            //            if completedInDay >= taskModel.availableAffirmationsPerDay, afBlDate != nil {
            if completedInDay >= taskModel.affiramtionsRepeatCount, afBlDate != nil {

               return
            }
            
            // когда все выполенно (должна стоять именно на этом месте)
            if completedAffirmValue >= taskModel.affiramtionsRepeatCount {
                return
            }
            
//            let progress: Double = Double(completedInDay)/Double(taskModel.availableAffirmationsPerDay)
            let progress: Double = Double(completedInDay)/Double(taskModel.affiramtionsRepeatCount)
            
            let value = 360 * progress
            let a = taskModel.affiramtionsRepeatCount
            let afTaskValue = a - completedInDay
            return
        }
    }
    
    func checkBreathProgress() {
        if let breathValue = UserDefaults.standard.get(key: .taskCountBreath) as? Int {
            let completedBreathInDay = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
            currentBreathCount = breathValue
            if currentBreathCount == 0 {
                return
            }
            
            let brBlDate = UserDefaults.standard.get(key: .breathTaskBlockDate) as? Date ?? nil
            if completedBreathInDay >= taskModel.breathRepeatCount, brBlDate != nil {
                return
            }
            
            // когда все выполенно (должна стоять именно на этом месте)
            if breathValue >= taskModel.breathRepeatCount {
                return
            }
            
            let progress: Double = Double(completedBreathInDay) / Double(taskModel.breathRepeatCount)
            let value = 360 * progress
            let breathTaskValue = taskModel.breathRepeatCount - completedBreathInDay
            return
        }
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
        
        progressTask.startAngle = 90
        let ag: Double = 360
        let angle = ag * percent
        progressTask.animate(toAngle: angle, duration: 0.3, completion: nil)
        
        if gifsArr.last == currentImgURL {
            gifImageView.image = UIImage.gif(url: gifsArr.last!!.absoluteString)
            return
        }
        
        if gifsArr.count == 3 { // 3 гифки только у выращенного 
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
