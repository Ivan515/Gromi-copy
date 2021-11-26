//
//  TotalProgressView.swift
//  Gromi
//
//  Created by Ivan Apet on 18.02.21.
//

import UIKit
import KDCircularProgress

class TotalProgressView: BaseNibView {

    @IBOutlet weak var circleView: UIView!
    @IBOutlet weak var affirmationCircleView: UIView!
    @IBOutlet weak var affirmationValueLbl: UILabel!
    @IBOutlet weak var breathCircleView: UIView!
    @IBOutlet weak var breathValueLbl: UILabel!
    @IBOutlet weak var totalLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var shadowView: UIView!
    
    @IBOutlet weak var progressAffirmation: KDCircularProgress!
    
    
    private var isfirst = true
    
    private var afDuration: Int!
    private var brDuration: Int!
    
    override func awakeFromNib() {
        super.awakeFromNib()   
    }
    
    
    override func draw(_ rect: CGRect) {
        configureText()
        if isfirst == false { return }
        isfirst = false
        configure()
        shadowView.configureSmallShadow(blackOpacity: 0.7)
        mainView.baseConfig()
        configureProgressView(progressView: progressAffirmation, fillColor: .affirmationsColor)
//        update()
    }
    
    func set(afDurationSeconds: Int, brDurationSeconds: Int) {
        self.afDuration = afDurationSeconds
        self.brDuration = brDurationSeconds
        update()
    }
    
    func update() {
        let totalTime = afDuration + brDuration
        let totalTimeString = totalTime.convertSecondsForStatistic()
        totalLbl.text = totalTimeString
        
        let afAngle = totalTime > 0 ? Double((Double(afDuration) / Double(totalTime)) * 360) : 0
        if progressAffirmation == nil || afAngle == 0 { return }
        progressAffirmation.trackColor = .breathColor
//        DispatchQueue.main.async {
            self.progressAffirmation.animate(toAngle: afAngle, duration: 0.3) { _ in
            }
//        }
    }

}

extension TotalProgressView {
    func configure() {
        circleView.baseConfig(isRound: true)
        affirmationCircleView.makeRound()
        affirmationCircleView.backgroundColor = .affirmationsColor
        breathCircleView.makeRound()
        breathCircleView.backgroundColor = .breathColor
        configureText()
        mainView.baseConfig()
    }
    
    func configureText() {
        affirmationValueLbl.text = "Affirmations".localized
        breathValueLbl.text = "Breathing".localized
    }
    
    func configureProgressView(progressView: KDCircularProgress, fillColor: UIColor) {
        progressView.backgroundColor = .clear
        progressView.startAngle = -90
        progressView.progressThickness = 0.3
        progressView.trackThickness = 0.3
        progressView.clockwise = true
        progressView.gradientRotateSpeed = 0
        progressView.roundedCorners = true
        progressView.glowMode = .forward
        progressView.glowAmount = 0.0
        progressView.set(colors: fillColor)
        progressView.trackColor = .mainColor
//        progressView.progressLayer.borderWidth = 1
//        progressView.progressLayer.borderColor = UIColor.affirmationsColor.cgColor
        progressView.layer.borderWidth = 1
        progressView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        progressView.makeRound()
        
//        trackColor = .breathColor
    }
}
