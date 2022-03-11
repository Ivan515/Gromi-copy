//
//  AffirmationPlayerViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 10.03.21.
//

import UIKit
import AVKit

protocol OnboardingDelegate: class {
    func affirmationIsDone()
    func breathIsDone()
}

class AffirmationPlayerViewController: UIViewController {
    
    @IBOutlet weak var affirmationView: UIView!
    @IBOutlet weak var affirmationImg: UIImageView!
    @IBOutlet weak var playerView: PlayerView!
    
    @IBOutlet weak var viewWithImg: UIView!
    @IBOutlet weak var readerPhotoImg: UIImageView!
    
    @IBOutlet weak var tempCloseBtn: UIButton!
    @IBOutlet weak var topBarView: UIView!
    
    @IBOutlet weak var centerViewHConstraint: NSLayoutConstraint! //-120
    @IBOutlet weak var topViewConstraint: NSLayoutConstraint!
    
    private var model: AffirmationModel!
    private var player: PlayerManager?
    
    private var reader: ReaderModel!
    
    private var timer: Timer?
    
    private var isFirst = true
    
    var isTask: Bool = false
    
    var isOnboard = false
    
    private var isNeedUpdateWithTaskComplete = false
    
    weak var delegate: OnboardingDelegate?
    

    override func viewDidLoad() {
        super.viewDidLoad()
        UIApplication.shared.isIdleTimerDisabled = true
        navigationController?.setNavigationBarHidden(true, animated: false)
        configure()
        timer = Timer.scheduledTimer(timeInterval: 2, target: self, selector: #selector(timerAction), userInfo: nil, repeats: true)

        AnalyticsManager.shared.logEvent(name: "Affirmations", properties: ["\(model.title.name)": "Push play"])
        AnalyticsManager.shared.logEvent(name: "Affirmations", properties: ["Task": isTask])
        AnalyticsManager.shared.logEvent(name: "Affirmations", properties: ["Task": "Start"])
    }
    
    @objc func timerAction() {
        addCircless()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        UIApplication.shared.isIdleTimerDisabled = false
        player?.stopAction()
        player = nil
        timer?.invalidate()
        timer = nil
        
        if isNeedUpdateWithTaskComplete {
//            TaskManager.shared.affrmationLissened()
            delegate?.affirmationIsDone()
//            let value = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
//            UserDefaults.standard.save(value: value + 1 , key: .taskCountAffirmations)
            NotificationCenter.default.post(name: .progressChanged, object: nil)
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        addCircless()
        isFirst = false
    }
    
    func set(model: AffirmationModel) {
        self.model = model
    }
    
    @IBAction func settingsAction(_ sender: Any) {
        topViewConstraint.constant = -200
        view.animate()
//        player?.pause()
        
        let vc = AffirmationsSettingsViewController.loadFromNib()
        vc.delegate = self
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overCurrentContext
        vc.currentVol = player?.getCurrentVolLvl() ?? 0
        present(vc, animated: true, completion: nil)
    }
    
    @IBAction func closeAction(_ sender: Any) {
        let alert = alert(title: "Quit_session".localized, message: "Quit_session_af".localized)
        alert.addAction(UIAlertAction(title: "Ok".localized, style: .default, handler: { _ in
//            self.isForceClose = true
            self.dismiss(animated: true, completion: nil)
        }))
        alert.addAction(UIAlertAction(title: "Cancel".localized, style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
        
    }

}

extension AffirmationPlayerViewController {
    func configure() {
//        viewWithImg.baseConfig()
        readerPhotoImg.makeRound()
        configureReaderPhoto()
        view.backgroundColor = .mainColor
        
        affirmationView.baseConfig(isRound: true)
        
        player = PlayerManager(mode: .affirmation)
        player?.delegate = self
        
        affirmationImg.image = model.image
        
        player?.playSound(fileName: model.makeFilePath())
        player?.setVolume(value: 0.5)
        
        playerView.delegate = self
        let time = player?.getTimeDuration(fileName: model.makeFilePath())
        let seconds = Int(time ?? 0)
        playerView.configure(title: model.title.name.localized, totalSeconds: seconds, mode: .affirmation)
        hiddenState(isAnimation: false)
        
        let v = UIView()
        v.frame = view.frame
        v.isUserInteractionEnabled = true
        view.insertSubview(v, at: view.subviews.count - 3)

        let tap = UITapGestureRecognizer(target: self, action: #selector(tapSelf))
        v.addGestureRecognizer(tap)
    }
    
    @objc func tapSelf() {
        tempCloseBtn.alpha = 1
        UIView.animate(withDuration: 1) {
            self.topBarView.alpha = 1
            self.playerView.alpha = 1
            self.centerViewHConstraint.constant = -120
            self.view.layoutIfNeeded()
        } completion: { _ in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.hiddenState(isAnimation: true)
            }
        }

    }
    
    func hiddenState(isAnimation: Bool) {
        tempCloseBtn.alpha = 0
        UIView.animate(withDuration: 1.5) {
            self.topBarView.alpha = 0
            self.playerView.alpha = 0
            self.centerViewHConstraint.constant = 0
            if isAnimation {
            self.view.layoutIfNeeded()
            }
        }
    }
    
    func configureReaderPhoto() {
        let readerId = UserDefaults.standard.get(key: .selectedVoiceId) as! String
        reader = GetReaders(id: readerId).first(where: {$0.id.rawValue == readerId})
        
//        readerPhotoImg.image = reader.photo
    }
    
    
    func addCircless() {
        let fCircle = UIView()
        fCircle.frame.size = affirmationView.frame.size
//        fCircle.center = affirmationView.center
        fCircle.backgroundColor = .clear
        fCircle.makeRound()
        fCircle.layer.borderWidth = 1
        fCircle.layer.borderColor = UIColor.white.cgColor
//        view.addSubview(fCircle)
        affirmationView.addSubview(fCircle)
        fCircle.pulse(scale: 1.3)
        
        let secCircle = UIView()
        secCircle.frame.size = affirmationView.frame.size
//        secCircle.center = affirmationView.center
        secCircle.backgroundColor = .clear
        secCircle.makeRound()
        secCircle.layer.borderWidth = 1
        secCircle.layer.borderColor = UIColor.white.withAlphaComponent(0.6).cgColor
//        view.addSubview(secCircle)
        affirmationView.addSubview(secCircle)
        secCircle.pulse(scale: 1.7)
    }
    
    func topViewVisibility(isShow: Bool) {
        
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
// MARK: - Delegates

extension AffirmationPlayerViewController: PlayerDelegate {
    func finishPlay(fileName: String) {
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
    }
}

extension AffirmationPlayerViewController: PlayerViewDelegate {
    func chnageState(isPlaing: Bool, isReplay: Bool) {
        if isReplay {
//            player?.play()
            play()
            player?.playSound(fileName: model.makeFilePath())
            return
        }
        isPlaing ? player?.play() : player?.pause()
    }
    
    func pause() {
        timer?.invalidate()
        timer = nil
    }
    
    func play() {
//        addCircless()
        timer = Timer.scheduledTimer(timeInterval: 2, target: self, selector: #selector(timerAction), userInfo: nil, repeats: true)
    }
}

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
