//
//  PlayerView.swift
//  Gromi
//
//  Created by Ivan Apet on 11.03.21.
//

import UIKit

protocol PlayerViewDelegate: class {
    func chnageState(isPlaing: Bool)
}

class PlayerView: BaseNibView {
    
    enum State {
        case plaing
        case pause
        
        var img: UIImage  {
            switch self {
            case .plaing: return R.image.pause()!
            case .pause: return R.image.playBtn()!
            }
        }
    }

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var progressView: UIProgressView!
    @IBOutlet weak var actionBtn: UIButton!
    @IBOutlet weak var currentTimeLbl: UILabel!
    @IBOutlet weak var totalTimeLbl: UILabel!
    
    private var state: State = .plaing
    
    weak var delegate: PlayerViewDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        backgroundColor = .clear
    }
    
    @IBAction func btnAction(_ sender: Any) {
        state = state == .plaing ? .pause : .plaing
        actionBtn.setImage(state.img, for: .normal)
        delegate?.chnageState(isPlaing: state == .plaing)
    }

}

extension PlayerView {
    func configure(title: String, totalTime: String, progressColor: UIColor) {
        titleLbl.configure(config: .viewControllerTitle)
        progressView.progressTintColor = progressColor
        titleLbl.text = title
        totalTimeLbl.text = totalTime
        progressView.progress = 0
        currentTimeLbl.text = "0:00"
        actionBtn.setImage(state.img, for: .normal)
    }
    
    func update(currentTime: String, progress: Float) {
        currentTimeLbl.text = currentTime
        progressView.setProgress(progress, animated: true)
    }
    
    func updateTotalTime(value: String) {
        totalTimeLbl.text = value
    }
}
