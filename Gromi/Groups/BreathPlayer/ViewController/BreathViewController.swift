//
//  BreathViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 9.03.21.
//

import UIKit
import AVKit

class BreathViewController: UIViewController {
    
    @IBOutlet weak var animationView: BreathAnimationView!
    @IBOutlet weak var infoView: BreathInfoView!
    @IBOutlet weak var setCountView: BreathSetView!
    @IBOutlet weak var breathPlayerView: PlayerView!
    
    @IBOutlet weak var timeLbl: UILabel!
    @IBOutlet weak var durationLbl: UILabel!
    @IBOutlet weak var actionNameLbl: UILabel!
    @IBOutlet weak var actionDurationLbl: UILabel!
    @IBOutlet weak var playView: UIView!
    @IBOutlet weak var closeBtn: UIButton!
    @IBOutlet weak var tempCloseBtn: UIButton!
    
    
    @IBOutlet weak var infoViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var animationHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var infoTopConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var setBotConstraint: NSLayoutConstraint! //50
    @IBOutlet weak var playBotConstraint: NSLayoutConstraint!

    var model = BreathBalanceModel
    private var currentNumberOfSets = 1
    private var totalSecondsDuration = 0
    
    private var timer: Timer?
    
    private var currentTime = 0
    private var currentStepTime = 0
    
    private var step = 0
    private var allActionsArr = [BreathActionBaseModel]()
    
    private var player: PlayerManager?
    
    var isTask = false
    
    var isOnboard = false
    
    weak var delegate: OnboardingDelegate?
    
    private var isForceClose = false
    private var isPlaing = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        UIApplication.shared.isIdleTimerDisabled = true
        navigationController?.setNavigationBarHidden(true, animated: false)
        tabBarController?.setTabBar(hidden: true)
//        playerBotConstraint.constant = -SCREEN_SIZE.height
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        tabBarController?.setTabBar(hidden: false)
        navigationController?.setNavigationBarHidden(false, animated: true)
        UIApplication.shared.isIdleTimerDisabled = false
        infoView.isHidden = true
        player?.stopAction()
        player = nil
        timer?.invalidate()
        timer = nil
        if isTask, isForceClose == false {
            delegate?.breathIsDone()
            NotificationCenter.default.post(name: .progressChanged, object: nil)
        }
    }
    
    @IBAction func closeAction(_ sender: Any) {
        if isPlaing {
            let alert = alert(title: "Quit_session".localized, message: "Quit_session_br".localized)
            alert.addAction(UIAlertAction(title: "Ok".localized, style: .default, handler: { _ in
                self.isForceClose = true
//                self.dismiss(animated: true, completion: nil)
                self.tabBarController?.setTabBar(hidden: false)
                self.navigationController?.popToRootViewController(animated: true)
            }))
            alert.addAction(UIAlertAction(title: "Cancel".localized, style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
            return
        }
//        dismiss(animated: true, completion: nil)
        navigationController?.popViewController(animated: true)
    }
    
    @IBAction func plAction(_ sender: Any) {
        isPlaing = true
        startBreath()
    }

}

extension BreathViewController {
    func configure() {
        timeLbl.text = "Time".localized
        timeLbl.textColor = UIColor().hex("3E4857")
        durationLbl.textColor = UIColor().hex("007AFF")
        view.backgroundColor = .mainColor
//        animationView.set(startWidth: 68)
        
        
        actionNameLbl.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        actionNameLbl.textColor = UIColor().hex("007AFF")
        actionNameLbl.isHidden = true
        actionNameLbl.text = ""
        
        actionDurationLbl.font = UIFont.systemFont(ofSize: 24, weight: .light)
        actionDurationLbl.textColor = UIColor().hex("007AFF")
        actionDurationLbl.isHidden = true
        actionDurationLbl.text = ""
        
        totalSecondsDuration = model.oneSetDuration
        
        infoView.set(model: model)
        infoView.delegate = self
        durationLbl.text = model.makeDurationString(setCount: currentNumberOfSets)
        setCountView.delegate = self
        
        breathPlayerView.configure(title: model.name.localized, totalSeconds: totalSecondsDuration, mode: .breath)
        
        allActionsArr.append(contentsOf: model.allActionsArray(numberOfSets: 1))
        
        player = PlayerManager(mode: .breath)
        player?.delegate = self
        
//        infoViewHeightConstraint.constant = SCREEN_SIZE.height > 700 ? 255 : 255
        
        animationHeightConstraint.constant = SCREEN_SIZE.height > 700 ? 538 : 420
        animationHeightConstraint.constant = SCREEN_SIZE.height > 900 ? 700 : animationHeightConstraint.constant
         
        setBotConstraint.constant = SCREEN_SIZE.height > 700 ? 190 : 208
    }
    
    func finishBreathSet() {
        if UIApplication.topViewController() != self {
            UIApplication.topViewController()?.dismiss(animated: true, completion: nil)
        }
        animationView.stopAnimate()
        openWellDone()
        if isTask == false { return }
        analyticsOnEndPlay()
        updateUDonEndPlay()
//        dismiss(animated: true, completion: nil)
    }
    
    func analyticsOnEndPlay() {
        let completedBR = UserDefaults.standard.get(key: .taskCountBreath) ?? 0
        let task = DatabaseManager.shared.getInProgressTask()
        let allTaskCount = task?.breathRepeatCount ?? 0
        print(completedBR)
//        AnalyticsManager.shared.logEvent(name: "Breath", properties: ["\(completedBR)": "\(allTaskCount)"])
        AnalyticsManager.shared.logEvent(name: "Breath", properties: ["Done": "\(completedBR) - \(allTaskCount)"])//Analytycs#
        
        if isOnboard { AnalyticsManager.shared.logEvent(name: "Tutorial", properties: ["Breath_task":"Finished"])} //Analytycs#
    }
    
    func updateUDonEndPlay() {
        let totalBrSeconds = UserDefaults.standard.get(key: .totalBrSeconds) as? Int ?? 0
        let savedTaskSeconds = UserDefaults.standard.get(key: .breathTaskSeconds) as? Int ?? 0
        let seconsDuration = Int(player?.getTimeDuration(fileName: model.soundFileName) ?? 0)
        UserDefaults.standard.save(value: savedTaskSeconds + seconsDuration, key: .breathTaskSeconds)
        UserDefaults.standard.save(value: totalBrSeconds + seconsDuration, key: .totalBrSeconds)
        
        let availableBreathTaskCount = UserDefaults.standard.get(key: .availableBreathTaskCount) as? Int ?? 0
        UserDefaults.standard.save(value: availableBreathTaskCount - 1, key: .availableBreathTaskCount)
        if availableBreathTaskCount - 1 <= 0 {
            UserDefaults.standard.save(value: Date(), key: .breathTaskBlockDate)
        }
    }
}

extension BreathViewController: PlayerDelegate {
    func finishPlay(fileName: String) {
        
    }
    
    func progressChanged(value: Float, currentTime: Double) {
        
    }
    
    func pause() {
        
    }
    
    func play() {
        
    }
}

// MARK: -
// MARK: - Change model Delegate

extension BreathViewController: ChangeBreathModelDelegate {
    func changedBreath(model: BreathBaseModel) {
        self.model = model
        allActionsArr.removeAll()
        allActionsArr.append(contentsOf: model.allActionsArray(numberOfSets: currentNumberOfSets))
        durationLbl.text = model.makeDurationString(setCount: currentNumberOfSets)
        totalSecondsDuration = model.oneSetDuration * currentNumberOfSets
        breathPlayerView.updateTotalTime(seconds: totalSecondsDuration, newName: model.name)
    }
    
    func startBreath() {
//        infoBotConstraint.constant = -SCREEN_SIZE.height
//        playerBotConstraint.constant = 0
        infoTopConstraint.constant = -SCREEN_SIZE.height
        setBotConstraint.constant = -SCREEN_SIZE.height
        playBotConstraint.constant = -SCREEN_SIZE.height
        
        view.animate(duration: 1)
        
        tempCloseBtn.alpha = 0
        UIView.animate(withDuration: 1.5) {
            self.closeBtn.alpha = 0
        }
        
        actionNameLbl.isHidden = false
        actionDurationLbl.isHidden = false
//        timeLbl.isHidden = true
//        durationLbl.isHidden = true
        
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector:#selector(timerAction), userInfo: nil, repeats: true)
        
        player?.playSound(fileName: model.soundFileName, breathSetsCount: currentNumberOfSets)
        animationView.startAnimate(model: model)
        
        let v = UIView()
        v.frame = view.frame
        v.isUserInteractionEnabled = true
        view.insertSubview(v, at: view.subviews.count - 2)

        let tap = UITapGestureRecognizer(target: self, action: #selector(tapSelf))
        v.addGestureRecognizer(tap)

        AnalyticsManager.shared.logEvent(name: "Breath", properties: ["Task": "Play"])
        AnalyticsManager.shared.logEvent(name: "Breath", properties: ["Task": "Start"])
    }
    
    @objc func tapSelf() {
        tempCloseBtn.alpha = 1
        UIView.animate(withDuration: 1) {
            self.closeBtn.alpha = 1
        } completion: { _ in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.tempCloseBtn.alpha = 0
                UIView.animate(withDuration: 1.5) {
                    self.closeBtn.alpha = 0
                }
            }
        }

    }
    
    @objc func timerAction() {
        currentTime += 1
        currentStepTime += 1
        
        if totalSecondsDuration - currentTime >= 0 {
            let time = (totalSecondsDuration - currentTime).secondsToMinutesSeconds()
            if time.1.contains("-") == false {
                durationLbl.text = "\(time.0):\(time.1)"
            }
        }
        
        let progress: Float = Float(Double(currentTime) / (Double(totalSecondsDuration)))
        breathPlayerView.update(currentSecond: currentTime, progress: progress)
        actionNameLbl.text = chkeckSetpName()
        if currentTime > totalSecondsDuration {
            timer?.invalidate()
            timer = nil
            player?.stopAction()
            animationView.stopAnimate()
            updateTask()
            finishBreathSet()
            return
        }
//        let progress: Float = Float(Double(currentTime) / (Double(totalSecondsDuration)))
//        breathPlayerView.update(currentSecond: currentTime, progress: progress)
    }
    
    func chkeckSetpName() -> String {
        if currentStepTime % allActionsArr[step].duration == 0, step < allActionsArr.count - 1 {
            step += 1
            currentStepTime = 0
        }
        var st = allActionsArr[step].duration - currentStepTime
        st = st < 0 ? 0 : st
        actionDurationLbl.text = "0\(st)" // count down
        return allActionsArr[step].name.localized
    }
    
    func updateTask() {
        if isTask == false { return }
        TaskManager.shared.breathTaskDone()
    }
    
    func openWellDone() {
        let vc = WellDoneAwardViewController.loadFromNib()
        vc.set(breathModel: model)
        vc.isTask = isTask
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
}

// MARK: -
// MARK: - Breath Delegate

extension BreathViewController: BreathSetDelegate {
    func setCountChanged(newCount: Int) {
        currentNumberOfSets = newCount
        infoView.setCountChange(newCount)
        totalSecondsDuration = model.oneSetDuration * currentNumberOfSets
        durationLbl.text = model.makeDurationString(setCount: currentNumberOfSets)
        breathPlayerView.updateTotalTime(seconds: totalSecondsDuration)
        allActionsArr.removeAll()
        allActionsArr.append(contentsOf: model.allActionsArray(numberOfSets: currentNumberOfSets))
    }
}
