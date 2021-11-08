//
//  MainActivityTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 12.02.21.
//

import UIKit
import KDCircularProgress
import SwiftGifOrigin

protocol MainActivityDelegate: class {
    func openTasks()
    func openTaskDetails(model: TaskModel)
    func openAffirmationTask(isOnboard: Bool)
    func openBreathTask(isOnboard: Bool)
    func showResetAlert()
    func treeIsDead()
}

class MainActivityTableCell: UITableViewCell {
    
    @IBOutlet weak var bigCircleImgView: UIImageView!
    
    @IBOutlet weak var mainBackView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    
    @IBOutlet weak var backAffirmationsView: UIView!
    @IBOutlet weak var backBreathView: UIView!
    
    
    @IBOutlet weak var affirmationsLbl: UILabel!
    @IBOutlet weak var breathLbl: UILabel!
    
    @IBOutlet weak var affirmationsValueLbl: UILabel!
    @IBOutlet weak var breathValueLbl: UILabel!
    
    @IBOutlet weak var affirmCheckIcon: UIImageView!
    @IBOutlet weak var breathCheckIcon: UIImageView!
    
    @IBOutlet weak var viewForAnimation: UIView!
    @IBOutlet weak var taskNameLbl: UILabel!
    
    @IBOutlet weak var currentTaskLbl: UILabel!
    @IBOutlet weak var currentTaskDescrLbl: UILabel!
    
    @IBOutlet weak var gifImageView: UIImageView!
    
    @IBOutlet weak var growNewView: UIView!
    @IBOutlet weak var grwoNewBtn: UIButton!
    
    @IBOutlet weak var affirmNameView: UIView!
    @IBOutlet weak var progressTask: KDCircularProgress! // start from 120, finish on 300
    
    @IBOutlet weak var deadTreeLbl: UILabel!
    
    private var isFirst = true
    
    var delegate: MainActivityDelegate?
    
    private var progressAffirmation: KDCircularProgress!
    private var progressBreath: KDCircularProgress!
//    private var progressTask: KDCircularProgress!
    
    private var taskModel: TaskModel!
    
    private var currentAffirmationCount = 0
    private var currentBreathCount = 0
    
    private let taskManager = TaskManager.shared
    private var currentImgURL: URL?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()

        
        mainBackView.makeSmallShadowOnBottom(shadowColor: UIColor().hex("8A9BBD").withAlphaComponent(0.38))
    
        let affirmTap = UITapGestureRecognizer(target: self, action: #selector(affirmTapAction))
        progressAffirmation = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
        progressAffirmation.addGestureRecognizer(affirmTap)
        addSubview(progressAffirmation)
        
        let breathTap = UITapGestureRecognizer(target: self, action: #selector(breathTapAction))
        progressBreath = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
        progressBreath.addGestureRecognizer(breathTap)
        addSubview(progressBreath)
        
//        progressTask = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 350, height: 350))
//        bigCircleImgView.addSubview(progressTask)
        //        insertSubview(progressTask, at: 1)
//        addSubview(progressTask)
                
        gifImageView.makeRound()
        titleLbl.isHidden = true
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        configureProgressView(progressView: progressAffirmation, centerView: backAffirmationsView, fillColor: #colorLiteral(red: 1, green: 0.434017539, blue: 0, alpha: 1))
        configureProgressView(progressView: progressBreath, centerView: backBreathView, fillColor: #colorLiteral(red: 0, green: 0.4710169435, blue: 1, alpha: 1))
//        configureProgressView(progressView: progressTask, centerView: bigCircleImgView, fillColor: UIColor().hex("34C759"))
//        progressTask.frame = CGRect(x: 0, y: 0, width: 350, height: 350)
        
        progressTask.startAngle = 120
        progressTask.progressThickness = 0.2
        progressTask.trackColor = .clear
        progressTask.progressColors = [UIColor().hex("34C759")]
        progressTask.progressThickness = 0.2
        progressTask.glowMode = .noGlow
        progressTask.roundedCorners = true
        
        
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
    
    func set(model: TaskModel?) {
        guard let model = model else {
            return
        }

        taskModel = model
        
        let isComplete = model.isComplete
        
        if isComplete {
            UserDefaults.standard.remove(key: .lastTaskDate)
            let appDelegate = UIApplication.shared.delegate as! AppDelegate
            appDelegate.removePendingNotification(type: .deadReminder)
        }
        
        affirmationsValueLbl.text = "\(model.availableAffirmationsPerDay)"
        breathValueLbl.text = "\(model.availableBreathPerDay)"
        currentTaskLbl.isHidden = false
        currentTaskLbl.text = model.treeModel!.name.localized
        
        isComplete ? completeState() : progressState()
        
        updateBlockedState()
        checkAffirmationProgress()
        checkBreathProgress()
        
        checkTaskName()
        if model.isTreeDead() {
            deadState()
            return
        }
        checkTaskStatus()
    }
    
    func updateBlockedState() {
        let completedAf = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let completedBr = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        let isAfBlocked = taskModel.checkAfTasksBlocked()
        let isBreathBlocked = taskModel.checkBreathTasksBlocked()
        var isNeedAlert = false
        
//        //reset af progress
//        if taskModel.isNeedToResetProgressFromAffirmations(),
//           let completedAfInDay = UserDefaults.standard.get(key: .completedAffirmationInDay) as? Int,
//           completedAfInDay > 0 {
//            UserDefaults.standard.save(value: 0, key: .completedAffirmationInDay)
////            UserDefaults.standard.save(value: 0, key: .completedBreathInDay)
//            UserDefaults.standard.save(value: completedAf - completedAfInDay, key: .taskCountAffirmations)
//            UserDefaults.standard.remove(key: .affirmationLastTaskDate)
//            isNeedAlert = true
//            print("%%%%%%%%%")
//            print("CLEARING AFFIRMATION PROGRESS")
//            print("%%%%%%%%%")
//        }
        
        if isAfBlocked == false, completedAf < taskModel.affiramtionsRepeatCount {
            UserDefaults.standard.remove(key: .affiramationTaskBlockDate)
            //когда задание разблокированно, ставим 0 на дневные задания (сбрасываем дневной прогресс)
            
            if let avAF = UserDefaults.standard.get(key: .availableAffirmationsTaskCount) as? Int,
               avAF == taskModel.availableAffirmationsPerDay {
                UserDefaults.standard.save(value: 0, key: .completedAffirmationInDay)
            }
        }
        
//        //reset br progress
//        if taskModel.isNeedToResetProgressFromBreath(),
//           let completedbrInDay = UserDefaults.standard.get(key: .completedBreathInDay) as? Int,
//           completedbrInDay > 0 {
////            UserDefaults.standard.save(value: 0, key: .completedAffirmationInDay)
//            UserDefaults.standard.save(value: 0, key: .completedBreathInDay)
//            UserDefaults.standard.save(value: completedBr - completedbrInDay, key: .taskCountBreath)
//            UserDefaults.standard.remove(key: .breathLastTaskDate)
//            isNeedAlert = true
//            print("%%%%%%%%%")
//            print("CLEARING BREATH PROGRESS")
//            print("%%%%%%%%%")
//        }
        
        if isBreathBlocked == false, completedBr < taskModel.breathRepeatCount {
            UserDefaults.standard.remove(key: .breathTaskBlockDate)
            //когда задание разблокированно, ставим 0 на дневные задания (сбрасываем дневной прогресс)
            if let avBR = UserDefaults.standard.get(key: .availableBreathTaskCount) as? Int,
               avBR == taskModel.availableBreathPerDay {
                UserDefaults.standard.save(value: 0, key: .completedBreathInDay)
            }
        }
        
//        if isNeedAlert {
//            delegate?.showResetAlert()
//        }
    }
    
    // MARK: -
    // MARK: - States

    func completeState() {
        backBreathView.isHidden = true
        backAffirmationsView.isHidden = true
        affirmNameView.isHidden = true
        growNewView.isHidden = false
        progressBreath.isHidden = true
        progressAffirmation.isHidden = true
        deadTreeLbl.isHidden = true
        grwoNewBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18)
        
        UserDefaults.standard.remove(key: .lastTaskDate)
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        appDelegate.removePendingNotification(type: .deadReminder)
    }
    
    func deadState() {
        backBreathView.isHidden = true
        backAffirmationsView.isHidden = true
        affirmNameView.isHidden = true
        growNewView.isHidden = false
        progressBreath.isHidden = true
        progressAffirmation.isHidden = true
        deadTreeLbl.isHidden = false
        
        gifImageView.image = R.image.deadTree()
        grwoNewBtn.setTitle("GrowNewTree".localized, for: .normal)
        grwoNewBtn.titleLabel?.font = UIFont.systemFont(ofSize: 16)
        progressTask.progress = 0
        
        delegate?.treeIsDead()
    }
    
    func progressState() {
        backBreathView.isHidden = false
        backAffirmationsView.isHidden = false
        affirmNameView.isHidden = false
        growNewView.isHidden = true
        progressBreath.isHidden = false
        progressAffirmation.isHidden = false
        deadTreeLbl.isHidden = true
    }
    
    // MARK: -
    // MARK: -
    
    func checkTaskName() {
        let affirmFileName = UserDefaults.standard.get(key: .selectedAffirmationFileName) as? String
        let afModel = Affirmations_Array.first(where: {$0.fileName.rawValue == affirmFileName})
        taskNameLbl.text = afModel?.title.name.localized // model.treeModel.name //affirm name
    }
    

    func configureProgressView(progressView: KDCircularProgress, centerView: UIView, fillColor: UIColor) {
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
        progressView.center = centerView.center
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

extension MainActivityTableCell {
    func configure() {
        growNewView.isHidden = true
        taskNameLbl.text = "No_tree".localized
        affirmationsValueLbl.text = "-"
        breathValueLbl.text = "-"
        currentTaskDescrLbl.text = ""
        currentTaskDescrLbl.text = ""
        
        mainBackView.backgroundColor = .mainColor
        selectionStyle = .none
        
        affirmationsLbl.textColor = .textMainColor
        breathLbl.textColor = .textMainColor
       

        viewForAnimation.backgroundColor = UIColor.white.withAlphaComponent(0.6)
        viewForAnimation.makeRound()
        viewForAnimation.layer.borderWidth = 1
        viewForAnimation.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        taskNameLbl.textColor = UIColor().hex("3E4857")//.textMainColor
        
        currentTaskLbl.textColor = .textMainColor
        currentTaskDescrLbl.textColor = .textMainColor
        
        affirmCheckIcon.isHidden = true
        breathCheckIcon.isHidden = true
        
        deadTreeLbl.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        deadTreeLbl.textColor = .textMainColor
        
        grwoNewBtn.setTitle("Grow_new".localized, for: .normal)
    }
    
    func configureTexts() {
        affirmationsLbl.text = "Affirmations".localized
        breathLbl.text = "Breath".localized
        titleLbl.text = "Choose_a_tree".localized
        deadTreeLbl.text = "Tree_is_dead".localized
    }
}


extension MainActivityTableCell {
    func checkAffirmationProgress() {
        if let completedAffirmValue = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int {
            let completedInDay = UserDefaults.standard.get(key: .completedAffirmationInDay) as? Int ?? 0
            currentAffirmationCount = completedAffirmValue
            if currentAffirmationCount == 0 {
                // задание не выполнялось
                affirmCheckIcon.isHidden = true
                progressAffirmation.animate(toAngle: 0, duration: 1, completion: nil)
                return
            }
            
            let afBlDate = UserDefaults.standard.get(key: .affiramationTaskBlockDate) as? Date ?? nil
            if completedInDay >= taskModel.availableAffirmationsPerDay, afBlDate != nil {
                // задания на день выполненны, круг полный
                affirmationsValueLbl.text = ""
                progressAffirmation.animate(toAngle: 360, duration: 1) { (_) in
                    self.affirmCheckIcon.isHidden = false
                }
                return
            }
            
            // когда все выполенно (должна стоять именно на этом месте)
            if completedAffirmValue >= taskModel.affiramtionsRepeatCount {
                affirmationsValueLbl.text = ""
                progressAffirmation.animate(toAngle: 360, duration: 1) { (_) in
                    self.affirmCheckIcon.isHidden = false
                }
                return
            }
            
            let progress: Double = Double(completedInDay)/Double(taskModel.availableAffirmationsPerDay)
            let value = 360 * progress
            affirmCheckIcon.isHidden = value == 0
            self.affirmCheckIcon.isHidden = true
            progressAffirmation.animate(toAngle: value, duration: 1) { (_) in
                //count of left tasks
            }
            let a = taskModel.availableAffirmationsPerDay
            let afTaskValue = a - completedInDay
            affirmationsValueLbl.text = "\(afTaskValue)"
//            progressAffirmation.progress = progress
            return
        }
        
        progressAffirmation.progress = 0
    }
    
    func checkBreathProgress() {
        if let breathValue = UserDefaults.standard.get(key: .taskCountBreath) as? Int {
            let completedBreathInDay = UserDefaults.standard.get(key: .completedBreathInDay) as? Int ?? 0
            currentBreathCount = breathValue
            if currentBreathCount == 0 {
                breathCheckIcon.isHidden = true
                progressBreath.animate(toAngle: 0, duration: 1, completion: nil)
                return
            }
            
            let brBlDate = UserDefaults.standard.get(key: .breathTaskBlockDate) as? Date ?? nil
            if completedBreathInDay >= taskModel.availableBreathPerDay, brBlDate != nil {
                breathValueLbl.text = ""
                progressBreath.animate(toAngle: 360, duration: 1) { (_) in
                    self.breathCheckIcon.isHidden = false
                }
                return
            }
            
            // когда все выполенно (должна стоять именно на этом месте)
            if breathValue >= taskModel.breathRepeatCount {
                breathValueLbl.text = ""
                progressBreath.animate(toAngle: 360, duration: 1) { (_) in
                    self.breathCheckIcon.isHidden = false
                }
                return
            }
            
            let progress: Double = Double(completedBreathInDay) / Double(taskModel.availableBreathPerDay)
            let value = 360 * progress
            breathCheckIcon.isHidden = value == 0
            self.breathValueLbl.isHidden = false
            self.breathCheckIcon.isHidden = true
            progressBreath.animate(toAngle: value, duration: 1) { (_) in
                //count of left tasks   
            }
            let breathTaskValue = taskModel.availableBreathPerDay - completedBreathInDay
            breathValueLbl.text = "\(breathTaskValue)"
//            progressBreath.progress = progress
            return
        }
         
        progressBreath.progress = 0
    }
    
    func checkTaskStatus() {
        guard let localTaskObj = AllTasksArray.first(where: {$0.id == taskModel.id}) else {return}
        let gifsArr = taskManager.getGifs(model: localTaskObj, allTasksCount: taskModel.getAllTaskCount())
        let currentStage = taskManager.getCurrentStage(model: localTaskObj)
        print("\n\n\n\n")
        print(gifsArr)
        print("\n\n\n\n*******\nCURRENT STAGE \(currentStage)\n*******\n\n")
        let percent = taskManager.getPercentOfTask(model: localTaskObj)
        currentTaskDescrLbl.text = "\(Int((percent * 100).rounded()))%"
        
        progressTask.startAngle = percent == 1 ? 90 : 120
        let ag: Double = percent == 1 ? 360 : 300
        let angle = ag * percent
        progressTask.animate(toAngle: angle, duration: 0.3, completion: nil)
        
        if gifsArr.last == currentImgURL {
            gifImageView.image = UIImage.gif(url: gifsArr.last!!.absoluteString)
            return
        }
//        if gifsArr.last == gifImageView.image.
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


