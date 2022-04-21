//
//  AffirmationPlayerViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 10.03.21.
//

import UIKit
import AVKit
import AVFoundation

protocol OnboardingDelegate: AnyObject {
    func affirmationIsDone()
    func breathIsDone()
}

class AffirmationPlayerViewController: UIViewController {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var affirmationView: UIView!
    @IBOutlet weak var affirmationImg: UIImageView!
    @IBOutlet weak var playerView: PlayerView!
    
    @IBOutlet weak var viewWithImg: UIView!
    @IBOutlet weak var readerPhotoImg: UIImageView!
    
    @IBOutlet weak var tempCloseBtn: UIButton!
    @IBOutlet weak var topBarView: UIView!
    
    @IBOutlet weak var setsView: BreathSetView!
    @IBOutlet weak var durationLbl: UILabel!
    @IBOutlet weak var timeLbl: UILabel!
    
    @IBOutlet weak var centerViewHConstraint: NSLayoutConstraint! //-120
    @IBOutlet weak var topViewConstraint: NSLayoutConstraint!
    
    private var model: AffirmationModel!
    private var player: PlayerManager?
    
    private var reader: ReaderModel!
    
    private var timer: Timer?
    private var timerForMakeTime: Timer?
    
    private var isFirst = true
    
    var isTask: Bool = false
    
    var isOnboard = false
    
    private var currentSetCount = 1
    private var trackDurationSeconds = 0
    private var currentSecond = 0
    
    private var v: UIView!
    
    private var isNeedUpdateWithTaskComplete = false
    
    weak var delegate: OnboardingDelegate?
    
    private var isPause = true
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        UIApplication.shared.isIdleTimerDisabled = true
        navigationController?.setNavigationBarHidden(true, animated: false)
        tabBarController?.setTabBar(hidden: true)
        configure()
        
        AnalyticsManager.shared.logEvent(name: "Affirmations", properties: ["\(model.title.name)": "Push play"])
        AnalyticsManager.shared.logEvent(name: "Affirmations", properties: ["Task": isTask])
        AnalyticsManager.shared.logEvent(name: "Affirmations", properties: ["Task": "Start"])
    }
    
    @objc func timerAction() {
        addCircless()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        tabBarController?.setTabBar(hidden: false)
        navigationController?.setNavigationBarHidden(false, animated: true)
        UIApplication.shared.isIdleTimerDisabled = false
        player?.stopAction()
        player = nil
        timer?.invalidate()
        timer = nil
        
        if isNeedUpdateWithTaskComplete {
            delegate?.affirmationIsDone()
            NotificationCenter.default.post(name: .progressChanged, object: nil)
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
//        addCircless()
        isFirst = false
    }
    
    func set(model: AffirmationModel) {
        self.model = model
    }
    
    @IBAction func settingsAction(_ sender: Any) {
        topViewConstraint.constant = -200
        view.animate()
        
        let vc = AffirmationsSettingsViewController.loadFromNib()
        vc.delegate = self
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overCurrentContext
        vc.currentVol = player?.getCurrentVolLvl() ?? 0
        present(vc, animated: true, completion: nil)
    }
    
    @IBAction func closeAction(_ sender: Any) {
        
        if isPause == false {
            let alert = alert(title: "Quit_session".localized, message: "Quit_session_af".localized)
            alert.addAction(UIAlertAction(title: "Ok".localized, style: .default, handler: { _ in
                //            self.isForceClose = true
//                self.dismiss(animated: true, completion: nil)
                self.tabBarController?.setTabBar(hidden: false)
                self.navigationController?.popToRootViewController(animated: true)
            }))
            alert.addAction(UIAlertAction(title: "Cancel".localized, style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
            return
        }
        navigationController?.popViewController(animated: true)
    }
    
}

extension AffirmationPlayerViewController {
    func configure() {
        readerPhotoImg.makeRound()
        configureReaderPhoto()
        view.backgroundColor = .mainColor
        
        affirmationView.baseConfig(isRound: true)
        
        affirmationImg.image = model.image
         
        playerView.delegate = self
        let time = getTimeDuration(fileName: model.makeFilePath())
        let seconds = Int(time)
        trackDurationSeconds = seconds
        currentSecond = seconds
        playerView.configure(title: model.title.name.localized, totalSeconds: seconds, mode: .affirmation)
        //        hiddenState(isAnimation: false)
        
        durationLbl.textColor = .affirmationsColor
        updateTimeString()
        
        timeLbl.text = "Time".localized
        
        titleLbl.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLbl.textColor = .affirmationsColor
        titleLbl.text = model.title.name.localized
        
        setsView.affirmationsState()
        setsView.delegate = self
    }
    
    @objc func tapSelf() {
        showHidden {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.hiddenState(isAnimation: true)
            }
        }
    }
    
    func showHidden(completion: @escaping (() -> ())) {
        tempCloseBtn.alpha = 1
        UIView.animate(withDuration: 1) {
            self.topBarView.alpha = 1
            self.playerView.alpha = 1
            //            self.centerViewHConstraint.constant = -120
            self.titleLbl.alpha = 1
            //            self.setsView.alpha = 1
            self.view.layoutIfNeeded()
        } completion: { _ in
            completion()
        }
        
    }
    
    func hiddenState(isAnimation: Bool) {
        if isPause {return}
        tempCloseBtn.alpha = 0
        UIView.animate(withDuration: 1.5) {
            self.topBarView.alpha = 0
            self.setsView.alpha = 0
            self.titleLbl.alpha = 0
            self.playerView.alpha = 0
            if isAnimation {
                self.view.layoutIfNeeded()
            }
        }
    }
    
    
    func configureReaderPhoto() {
        let readerId = UserDefaults.standard.get(key: .selectedVoiceId) as! String
        reader = GetReaders(id: readerId).first(where: {$0.id.rawValue == readerId})
    }
    
    
    func addCircless() {
        let fCircle = UIView()
        fCircle.frame.size = affirmationView.frame.size
        
        fCircle.backgroundColor = .clear
        fCircle.makeRound()
        fCircle.layer.borderWidth = 1
        fCircle.layer.borderColor = UIColor.white.cgColor
        
        affirmationView.addSubview(fCircle)
        fCircle.pulse(scale: 1.3)
        
        let secCircle = UIView()
        secCircle.frame.size = affirmationView.frame.size
        
        secCircle.backgroundColor = .clear
        secCircle.makeRound()
        secCircle.layer.borderWidth = 1
        secCircle.layer.borderColor = UIColor.white.withAlphaComponent(0.6).cgColor
        
        affirmationView.addSubview(secCircle)
        secCircle.pulse(scale: 1.7)
    }
    
    func topViewVisibility(isShow: Bool) {
        
    }
    
    func addTapForHide() {
        v = UIView()
        v.frame = view.frame
        v.isUserInteractionEnabled = true
        view.insertSubview(v, at: view.subviews.count - 7)
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(tapSelf))
        v.addGestureRecognizer(tap)
    }
    
    func openWellDone() {
        let vc = WellDoneAwardViewController.loadFromNib()
        vc.set(affirmationModel: model)
        vc.isTask = isTask
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
}

// MARK: -
// MARK: - PlayerDelegate

extension AffirmationPlayerViewController: PlayerDelegate {
    func finishPlay(fileName: String) {
        UIView.animate(withDuration: 0.3) {
            self.playerView.alpha = 0
        }
        currentSetCount = currentSetCount > 0 ? currentSetCount - 1 : 0
        if currentSetCount > 0 {
            currentSecond -= 1
            
            player?.stopAction()
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.updateTimeString()
                self.player?.playSound(fileName: self.model.makeFilePath())
            }
            return
        }
        
        updateTimeString()
        if UIApplication.topViewController() != self {
            UIApplication.topViewController()?.dismiss(animated: true, completion: nil)
        }
        timer?.invalidate()
        playerView.setNeedsLayout()
        playerView.finishPlaing()
        openWellDone()
        if isTask == false {return}
        updateUDonEndPlay(fileName: fileName)
        TaskManager.shared.affrmationLissened()
        analyticsOnEndPlay()
        isNeedUpdateWithTaskComplete = true
    }
    
    func analyticsOnEndPlay() {
        let completedAF = UserDefaults.standard.get(key: .taskCountAffirmations) ?? 0
        let task = DatabaseManager.shared.getInProgressTask()
        let allTaskCount = task?.affiramtionsRepeatCount ?? 0
        //        AnalyticsManager.shared.logEvent(name: "Affirmations", properties: ["\(completedAF)": "\(allTaskCount)"])
        AnalyticsManager.shared.logEvent(name: "Affirmations", properties: ["Done": "\(completedAF) - \(allTaskCount)"])//Analytycs#
        
        if isOnboard { AnalyticsManager.shared.logEvent(name: "Tutorial", properties: ["Affirmation_task":"Finished"])} //Analytycs#
    }
    
    func updateUDonEndPlay(fileName: String) {
        let availableAfCount = UserDefaults.standard.get(key: .availableAffirmationsTaskCount) as? Int ?? 1
        UserDefaults.standard.save(value: availableAfCount - 1, key: .availableAffirmationsTaskCount)
        
        let totalAfSecond = UserDefaults.standard.get(key: .totalAfSeconds) as? Int ?? 0
        let savedTaskSeconds = UserDefaults.standard.get(key: .affirmationsTaskSeconds) as? Int ?? 0
        let seconsDuration = Int(player?.getTimeDuration(fileName: fileName) ?? 0)
        UserDefaults.standard.save(value: savedTaskSeconds + seconsDuration, key: .affirmationsTaskSeconds)
        UserDefaults.standard.save(value: totalAfSecond + seconsDuration, key: .totalAfSeconds)
        if availableAfCount - 1 <= 0 {
            UserDefaults.standard.save(value: Date(), key: .affiramationTaskBlockDate)
        }
    }
    
    func progressChanged(value: Float, currentTime: Double) {
        let time = Int(currentTime)
        playerView.update(currentSecond: time, progress: value)
        currentSecond -= 1
        updateTimeString()
    }
}

// MARK: -
// MARK: - Play view delegate

extension AffirmationPlayerViewController: PlayerViewDelegate {
    func chnageState(isPlaing: Bool, isReplay: Bool) {
        if isReplay {
            play()
            player?.playSound(fileName: model.makeFilePath())
            return
        }
        guard let player = player else {
            isPause = false
            player = PlayerManager(mode: .affirmation)
            player?.delegate = self
            player?.playSound(fileName: model.makeFilePath())
            player?.setVolume(value: 0.5)
            addTapForHide()
            hiddenState(isAnimation: true)
            timer = Timer.scheduledTimer(timeInterval: 2, target: self, selector: #selector(timerAction), userInfo: nil, repeats: true)
            addCircless()
            return
        }
        isPlaing ? player.play() : player.pause()
        isPause = !isPlaing
        v.isUserInteractionEnabled = isPlaing
        if isPlaing == false {
            showHidden {
                
            }
        } else {
            hiddenState(isAnimation: true)
        }
    }
    
    func pause() {
        timer?.invalidate()
        timer = nil
    }
    
    func play() {
        timer = Timer.scheduledTimer(timeInterval: 2, target: self, selector: #selector(timerAction), userInfo: nil, repeats: true)
    }
}

// MARK: -
// MARK: - Settings

extension AffirmationPlayerViewController: AffirmationsSettingsDelegate {
    func showDefState() {
        topViewConstraint.constant = 0
        view.animate()
    }
    
    func volumeChanged(lvl: Float) {
        player?.setVolume(value: lvl)
    }
    
    func readerSelected(model: ReaderModel, volume: Float) {
        player?.setVolume(value: volume)
        let readerId = UserDefaults.standard.get(key: .selectedVoiceId) as! String
        if readerId == model.id.rawValue {
            return
        }
        UserDefaults.standard.save(value: model.id.rawValue, key: .selectedVoiceId)
        configureReaderPhoto()
        progressChanged(value: 0, currentTime: 0)
        player?.playSound(fileName: self.model.makeFilePath())
        
        let time = player?.getTimeDuration(fileName: self.model.makeFilePath())
        let timeInt = Int(time ?? 0)
        playerView.updateTotalTime(seconds: timeInt)
    }
}

extension AffirmationPlayerViewController: BreathSetDelegate {
    func setCountChanged(newCount: Int) {
        currentSetCount = newCount
        let allTrackSeconnds = Int(trackDurationSeconds * currentSetCount)
        currentSecond = allTrackSeconnds + newCount - 1
        updateTimeString()
    }
    
    func getTimeDuration(fileName: String) -> TimeInterval {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "mp3") else { return 0 }
        let audioPlayer = try? AVAudioPlayer(contentsOf: url, fileTypeHint: AVFileType.mp3.rawValue)
        return audioPlayer?.duration ?? 0
    }
    
    func updateTimeString() {
        let t = currentSecond.secondsToMinutesSeconds()
        durationLbl.text = "\(t.0):\(t.1)"
    }
}
