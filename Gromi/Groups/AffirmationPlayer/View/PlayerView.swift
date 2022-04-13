//
//  PlayerView.swift
//  Gromi
//
//  Created by Ivan Apet on 11.03.21.
//

import UIKit

protocol PlayerViewDelegate: AnyObject {
    func chnageState(isPlaing: Bool, isReplay: Bool)
}

class PlayerView: BaseNibView {
    
    enum State {
        case plaing
        case pause
        case replay
        
        var img: UIImage  {
            switch self {
            case .plaing: return R.image.pause()!
            case .pause: return R.image.playBtn()!
            case .replay: return R.image.replay()!
            }
        }
    }
    
    enum Mode {
        case affirmation
        case breath
        
        var color: UIColor {
            switch self {
            case .affirmation: return .affirmationsColor
            case .breath: return .breathColor
            }
        }
    }

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var progressView: UIProgressView!
    @IBOutlet weak var actionBtn: UIButton!
    @IBOutlet weak var currentTimeLbl: UILabel!
    @IBOutlet weak var totalTimeLbl: UILabel!
    
    private var state: State = .pause
    
    weak var delegate: PlayerViewDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        backgroundColor = .clear
    }
    
    @IBAction func btnAction(_ sender: Any) {
        if state == .replay {
            state = .plaing
            actionBtn.setImage(state.img, for: .normal)
            delegate?.chnageState(isPlaing: true, isReplay: true)
            progressView.progress = 0
            currentTimeLbl.text = "00:00"
            return
        }
        state = state == .plaing ? .pause : .plaing
        actionBtn.setImage(state.img, for: .normal)
        delegate?.chnageState(isPlaing: state == .plaing, isReplay: false)
    }
    
    func finishPlaing() {
        state = .replay
        actionBtn.setImage(state.img, for: .normal)
    }

}

extension PlayerView {
    func configure(title: String, totalSeconds: Int, mode: Mode = .affirmation) {
        let time = totalSeconds.secondsToMinutesSeconds()
        if mode == .affirmation {
            titleLbl.isHidden = true
            progressView.isHidden = true
            totalTimeLbl.isHidden = true
            currentTimeLbl.isHidden = true
        }
        titleLbl.configure(config: .viewControllerTitle)
        progressView.progressTintColor = mode.color
        titleLbl.text = title
        totalTimeLbl.text = "\(time.0):\(time.1)"
        progressView.progress = 0
        currentTimeLbl.text = "00:00"
        actionBtn.setImage(state.img, for: .normal)
        actionBtn.isHidden = mode == .breath
    }
    
    func update(currentSecond: Int, progress: Float) {
        let time = currentSecond.secondsToMinutesSeconds()
        currentTimeLbl.text = "\(time.0):\(time.1)"
        
        UIView.animate(withDuration: 1.4) {
            self.progressView.setProgress(progress, animated: true)
        }
    }
    
    func updateTotalTime(seconds: Int, newName: String? = nil) {
        let time = seconds.secondsToMinutesSeconds()
        totalTimeLbl.text = "\(time.0):\(time.1)"
        if let name = newName {
            titleLbl.text = name
        }
    }
}
