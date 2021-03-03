//
//  TotalProgressView.swift
//  Gromi
//
//  Created by Ivan Apet on 18.02.21.
//

import UIKit
import KDCircularProgress

class TotalProgressView: UIView {

    @IBOutlet weak var circleView: UIView!
    @IBOutlet weak var affirmationCircleView: UIView!
    @IBOutlet weak var affirmationValueLbl: UILabel!
    @IBOutlet weak var breathCircleView: UIView!
    @IBOutlet weak var breathValueLbl: UILabel!
    @IBOutlet weak var totalLbl: UILabel!
    
    private var isfirst = true
    
    private var progressAffirmation: KDCircularProgress!
    private var progressBreath: KDCircularProgress!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    override func draw(_ rect: CGRect) {
        progressAffirmation = KDCircularProgress(frame: CGRect(x: -5, y: -5, width: 155, height: 155))
        configureProgressView(progressView: progressAffirmation, centerView: circleView, fillColor: .affirmationsColor)
        progressAffirmation.progress = 0.6
        circleView.addSubview(progressAffirmation)
    }

}

extension TotalProgressView {
    func configure() {
        baseConfig()
        circleView.baseConfig(isRound: true)
        
        affirmationCircleView.makeRound()
        affirmationCircleView.backgroundColor = .affirmationsColor
        breathCircleView.makeRound()
        breathCircleView.backgroundColor = .breathColor
        
//        progressBreath = KDCircularProgress(frame: totalCircleView.frame)
//        configureProgressView(progressView: progressBreath, centerView: totalCircleView, fillColor: .breathColor)
//        progressBreath.progress = 1
//        totalCircleView.addSubview(progressBreath)
    }
    
    func configureProgressView(progressView: KDCircularProgress, centerView: UIView, fillColor: UIColor) {
        progressView.backgroundColor = .clear
        progressView.startAngle = -90
        progressView.progressThickness = 0.4
        progressView.trackThickness = 0.4
        progressView.clockwise = true
        progressView.gradientRotateSpeed = 0
        progressView.roundedCorners = true
        progressView.glowMode = .forward
        progressView.glowAmount = 0.0
        progressView.set(colors: fillColor)
        progressView.trackColor = .breathColor
//        progressView.center = centerView.center
    }
}
