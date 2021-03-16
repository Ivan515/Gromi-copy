//
//  AffirmationPlayerViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 10.03.21.
//

import UIKit
import AVKit

class AffirmationPlayerViewController: UIViewController {
    
    @IBOutlet weak var affirmationView: UIView!
    @IBOutlet weak var affirmationImg: UIImageView!
    @IBOutlet weak var playerView: PlayerView!
    
    @IBOutlet weak var viewWithImg: UIView!
    @IBOutlet weak var readerPhotoImg: UIImageView!
    @IBOutlet weak var topViewConstraint: NSLayoutConstraint!
    
    private var model: AffirmationModel!
    private var player: PlayerManager?
    
    private var reader: ReaderModel!
    
    private var timer: Timer?
    
    private var isFirst = true

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.setNavigationBarHidden(true, animated: false)
        configure()
        timer = Timer.scheduledTimer(timeInterval: 2, target: self, selector: #selector(timerAction), userInfo: nil, repeats: true)
    }
    
    @objc func timerAction() {
        addCircless()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        player?.stopAction()
        player = nil
        timer?.invalidate()
        timer = nil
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
        player?.pause()
        let vc = AffirmationsSettingsViewController.loadFromNib()
        vc.delegate = self
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overCurrentContext
        vc.currentVol = player?.getCurrentVolLvl() ?? 0
        present(vc, animated: true, completion: nil)
    }
    
    @IBAction func closeAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }

}

extension AffirmationPlayerViewController {
    func configure() {
        viewWithImg.baseConfig(isRound: true)
        readerPhotoImg.makeRound()
        configureReaderPhoto()
        view.backgroundColor = .mainColor
        
        affirmationView.baseConfig(isRound: true)
        
        player = PlayerManager()
        player?.delegate = self
        affirmationImg.image = model.image
        
        player?.playSound(fileName: model.makeFilePath())
        
        playerView.delegate = self
        let time = player?.getTimeDuration(fileName: model.makeFilePath())
        let aa = Int(time ?? 0).secondsToMinutesSeconds()
        let timeString = "\(aa.0):\(aa.1)"
        playerView.configure(title: model.title.name.localized, totalTime: timeString, progressColor: .affirmationsColor)
        
        
    }
    
    func configureReaderPhoto() {
        let readerId = UserDefaults.standard.get(key: .selectedVoiceId) as! String
        reader = GetReaders(id: readerId).first(where: {$0.id.rawValue == readerId})
        
        readerPhotoImg.image = reader.photo
    }
    
    
    func addCircless() {
        let fCircle = UIView()
        fCircle.frame.size = affirmationView.frame.size
        fCircle.center = affirmationView.center
        fCircle.backgroundColor = .clear
        fCircle.makeRound()
        fCircle.layer.borderWidth = 1
        fCircle.layer.borderColor = UIColor.white.cgColor
        view.addSubview(fCircle)
        fCircle.pulse(scale: 1.3)
        
        let secCircle = UIView()
        secCircle.frame.size = affirmationView.frame.size
        secCircle.center = affirmationView.center
        secCircle.backgroundColor = .clear
        secCircle.makeRound()
        secCircle.layer.borderWidth = 1
        secCircle.layer.borderColor = UIColor.white.withAlphaComponent(0.6).cgColor
        view.addSubview(secCircle)
        secCircle.pulse(scale: 1.7)
    }
    
    func topViewVisibility(isShow: Bool) {
        
    }
}

extension AffirmationPlayerViewController: PlayerDelegate {
    func finishPlay(fileName: String) {
        timer?.invalidate()
        playerView.setNeedsLayout()
    }
    
    func progressChanged(value: Float, currentTime: Double) {
        let time = Int(currentTime).secondsToMinutesSeconds()
        let ss = "\(time.0):\(time.1)"
        playerView.update(currentTime: ss, progress: value)
    }
}

extension AffirmationPlayerViewController: PlayerViewDelegate {
    func chnageState(isPlaing: Bool) {
        isPlaing ? player?.play() : player?.pause()
    }
    
    func pause() {
        timer?.invalidate()
        timer = nil
    }
    
    func play() {
        addCircless()
        timer = Timer.scheduledTimer(timeInterval: 2, target: self, selector: #selector(timerAction), userInfo: nil, repeats: true)
    }
}

extension AffirmationPlayerViewController: AffirmationsSettingsDelegate {
    func readerSelected(model: ReaderModel, volume: Float) {
        topViewConstraint.constant = 0
        view.animate()
        
        player?.setVolume(value: volume)
        let readerId = UserDefaults.standard.get(key: .selectedVoiceId) as! String
        if readerId == model.id.rawValue {
            player?.play()
            return
        }
        UserDefaults.standard.save(value: model.id.rawValue, key: .selectedVoiceId)
        configureReaderPhoto()
        progressChanged(value: 0, currentTime: 0)
        player?.playSound(fileName: self.model.makeFilePath())
        
        let time = player?.getTimeDuration(fileName: self.model.makeFilePath())
        let aa = Int(time ?? 0).secondsToMinutesSeconds()
        let timeString = "\(aa.0):\(aa.1)"
        playerView.updateTotalTime(value: timeString)
    }
}
