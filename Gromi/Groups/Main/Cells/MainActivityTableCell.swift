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
    func openTaskDetails()
}

class MainActivityTableCell: UITableViewCell {
    
    @IBOutlet weak var mainBackView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    
    @IBOutlet weak var backAffirmationsView: UIView!
    @IBOutlet weak var backBreathView: UIView!
    
    
    @IBOutlet weak var affirmationsLbl: UILabel!
    @IBOutlet weak var breathLbl: UILabel!
    
    @IBOutlet weak var affirmationsValueLbl: UILabel!
    @IBOutlet weak var breathValueLbl: UILabel!
    
    @IBOutlet weak var viewForAnimation: UIView!
    @IBOutlet weak var taskNameLbl: UILabel!
    
    @IBOutlet weak var currentTaskLbl: UILabel!
    @IBOutlet weak var currentTaskDescrLbl: UILabel!
    
    @IBOutlet weak var gifImageView: UIImageView!
    
    private var isFirst = true
    
    var delegate: MainActivityDelegate?
    
    private var progressAffirmation: KDCircularProgress!
    private var progressBreath: KDCircularProgress!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
         mainBackView.makeSmallShadowOnBottom(shadowColor: UIColor().hex("8A9BBD").withAlphaComponent(0.38))
        
        progressAffirmation = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
        addSubview(progressAffirmation)
        
        progressBreath = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
        addSubview(progressBreath)
        
        gifImageView.image = UIImage.gif(name: "xmas-tree_idle_03")
//        gifImageView.image = UIImage.gif(url: "https://media3.giphy.com/media/VRhsYYBw8AE36/giphy.gif?cid=ecf05e47l36hfvqs91uiwjl8prykf8oyprnjwuh8oyhcjudc&rid=giphy.gif")
        gifImageView.makeRound()
        titleLbl.isHidden = true
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        configure()
        isFirst = false
    }
    
    @IBAction func taskActionAction(_ sender: Any) {
        delegate?.openTasks()
    }
    
    @IBAction func imageTapAction(_ sender: Any) {
        delegate?.openTaskDetails()
    }
    
    func set() {
        affirmationsValueLbl.text = "-"
        breathValueLbl.text = "-"
        taskNameLbl.text = "No_tree".localized
        
//        currentTaskLbl.text = "".localized
//        currentTaskDescrLbl.text = "".localized
        currentTaskLbl.isHidden = true
        currentTaskDescrLbl.isHidden = true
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
   
    
}

extension MainActivityTableCell {
    func configure() {
        configureProgressView(progressView: progressAffirmation, centerView: backAffirmationsView, fillColor: #colorLiteral(red: 1, green: 0.434017539, blue: 0, alpha: 1))
        configureProgressView(progressView: progressBreath, centerView: backBreathView, fillColor: #colorLiteral(red: 0, green: 0.4710169435, blue: 1, alpha: 1))
        
        progressAffirmation.progress = 0.6
        progressBreath.progress = 0.3
        
        mainBackView.backgroundColor = .mainColor
        selectionStyle = .none
        
        
        affirmationsLbl.textColor = .textMainColor
        breathLbl.textColor = .textMainColor
       
        
        viewForAnimation.backgroundColor = UIColor.white.withAlphaComponent(0.6)
        viewForAnimation.makeRound()
        viewForAnimation.layer.borderWidth = 1
        viewForAnimation.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        
        
        taskNameLbl.textColor = .textMainColor
        
        currentTaskLbl.textColor = .textMainColor
        currentTaskDescrLbl.textColor = .textMainColor
        
//        let tip = EasyTipView(text: "Текст здесь")
//        tip.show(forView: backAffirmationsView)
    }
    
    func configureTexts() {
        affirmationsLbl.text = "Affirmations".localized
        breathLbl.text = "Breath".localized
        titleLbl.text = "Choose_a_tree".localized
    }
}

