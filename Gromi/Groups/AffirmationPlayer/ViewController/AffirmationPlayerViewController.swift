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
    
    private var model: AffirmationModel!
    private var player: PlayerManager?
    
    private var timer: Timer?
    
    private var isFirst = true

    override func viewDidLoad() {
        super.viewDidLoad()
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

}

extension AffirmationPlayerViewController {
    func configure() {
        configureNavig()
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
    
    func configureNavig() {
        navigationController?.setNavigationBarHidden(false, animated: false)
        
        let rightBarButtonItem = UIBarButtonItem.init(image: R.image.ic_close(), style: .done, target: self, action: #selector(closeAction))
        rightBarButtonItem.tintColor = #colorLiteral(red: 0.4631550312, green: 0.5294024944, blue: 0.6453489661, alpha: 1)
        navigationItem.rightBarButtonItem = rightBarButtonItem
        
        let leftBarButtonItem = UIBarButtonItem.init(image: R.image.configure(), style: .done, target: self, action: #selector(playerConfiguration))
        leftBarButtonItem.tintColor = #colorLiteral(red: 0.4631550312, green: 0.5294024944, blue: 0.6453489661, alpha: 1)
        navigationItem.leftBarButtonItem = leftBarButtonItem
    }
    
    @objc func closeAction() {
        dismiss(animated: true, completion: nil)
    }
    
    @objc func playerConfiguration() {
        navigationController?.setNavigationBarHidden(true, animated: true)
        player?.pause()
        let vc = AffirmationsSettingsViewController.loadFromNib()
        vc.delegate = self
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overCurrentContext
        present(vc, animated: true, completion: nil)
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
}

extension AffirmationPlayerViewController: AffirmationsSettingsDelegate {
    func readerSelected(model: ReaderModel) {
        navigationController?.setNavigationBarHidden(false, animated: true)
        UserDefaults.standard.save(value: model.id.rawValue, key: .selectedVoiceId)
        progressChanged(value: 0, currentTime: 0)
        player?.playSound(fileName: self.model.makeFilePath())
        
        let time = player?.getTimeDuration(fileName: self.model.makeFilePath())
        let aa = Int(time ?? 0).secondsToMinutesSeconds()
        let timeString = "\(aa.0):\(aa.1)"
        playerView.updateTotalTime(value: timeString)
    }
}
