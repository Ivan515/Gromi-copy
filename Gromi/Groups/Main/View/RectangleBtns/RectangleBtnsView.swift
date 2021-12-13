//
//  RectangleBtnsView.swift
//  Gromi
//
//  Created by Ivan Apet on 8.12.21.
//

import UIKit
import KDCircularProgress

class RectangleBtnsView: BaseNibView {
    
    @IBOutlet weak var affirmationProgressView: KDCircularProgress!
    @IBOutlet weak var breathProgressView: KDCircularProgress!
    
    @IBOutlet weak var affirmationsValueLbl: UILabel!
    @IBOutlet weak var breathValueLbl: UILabel!
    @IBOutlet weak var affirmCheckIcon: UIImageView!
    @IBOutlet weak var breathCheckIcon: UIImageView!
    
    @IBOutlet weak var afBtn: UIButton!
    @IBOutlet weak var brBtn: UIButton!
    
    @IBOutlet weak var afBtnBackView: UIView!
    @IBOutlet weak var brBtnBackView: UIView!
    
    @IBOutlet weak var afLbl: UILabel!
    @IBOutlet weak var brLbl: UILabel!
    
    private var isFirst = true
    var delegate: MainActivityDelegate?
    
    private var taskModel: TaskModel!
    
    private var currentAffirmationCount = 0
    private var currentBreathCount = 0
    
    private let taskManager = TaskManager.shared

    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        super.draw(rect)
        configure()
        isFirst = false
    }
    
    @IBAction func afActionAction(_ sender: Any) {
        delegate?.openAffirmationTask(isOnboard: false)
    }
    
    @IBAction func brAction(_ sender: Any) {
        delegate?.openBreathTask(isOnboard: false)
    }

}

extension RectangleBtnsView {
    func configure() {
        backgroundColor = .mainColor
        layer.borderWidth = 1
        layer.borderColor = UIColor.white.withAlphaComponent(0.8).cgColor
        
        afBtnBackView.baseConfig()
        brBtnBackView.baseConfig()
        
        afBtnBackView.configureBtnShadow(shadowRadius: 8)
        brBtnBackView.configureBtnShadow(shadowRadius: 8)
        
        afBtn.baseConfig()
        afBtn.setTitle("", for: .normal)
        brBtn.baseConfig()
        brBtn.setTitle("", for: .normal)
        
        affirmCheckIcon.isHidden = true
        breathCheckIcon.isHidden = true
        
        configureProgressView(progressView: affirmationProgressView, fillColor: #colorLiteral(red: 1, green: 0.434017539, blue: 0, alpha: 1))
        configureProgressView(progressView: breathProgressView, fillColor: #colorLiteral(red: 0, green: 0.4710169435, blue: 1, alpha: 1))
    }
    
    func configureProgressView(progressView: KDCircularProgress, fillColor: UIColor) {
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
    }
    
    func configureTexts() {
        afLbl.text = "Affirmations".localized
        afLbl.textColor = .affirmationsColor
        afLbl.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        
        brLbl.text = "Breath".localized
        brLbl.textColor = .breathColor
        brLbl.font = UIFont.systemFont(ofSize: 18, weight: .medium)
    }
}

extension RectangleBtnsView {
    func set(model: TaskModel?) {
        guard let model = model else {
            return
        }

        taskModel = model
        
        let isComplete = model.isComplete
        
        if isComplete {
            UserDefaults.standard.remove(key: .lastTaskDate)
            let appDelegate = UIApplication.shared.delegate as! AppDelegate
            appDelegate.removePendingNotification(type: .deadReminder)
            isHidden = true
            return
        }
        
        //no limits
        affirmationsValueLbl.text = "\(model.affiramtionsRepeatCount)"
        breathValueLbl.text = "\(model.breathRepeatCount)"
        
        checkAffirmationProgress()
        checkBreathProgress()
    }
    
    func checkAffirmationProgress() {
        affirmationProgressView.isHidden = false //true - когда заполняется полностью
        
        if let completedAffirmValue = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int {
//            let completedInDay = UserDefaults.standard.get(key: .completedAffirmationInDay) as? Int ?? 0
            let completedInDay = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
            currentAffirmationCount = completedAffirmValue
            if currentAffirmationCount == 0 {
                // задание не выполнялось
                UIView.transition(with: self.affirmCheckIcon, duration: 0.4,
                                  options: .transitionFlipFromTop,
                                  animations: {
                    self.affirmCheckIcon.isHidden = true
                })
                affirmationProgressView.animate(toAngle: 0, duration: 1, completion: nil)
                return
            }
            
            // задания на день выполненны, круг полный
            let afBlDate = UserDefaults.standard.get(key: .affiramationTaskBlockDate) as? Date ?? nil
            //            if completedInDay >= taskModel.availableAffirmationsPerDay, afBlDate != nil {
            if completedInDay >= taskModel.affiramtionsRepeatCount, afBlDate != nil {

                affirmationsValueLbl.text = ""
                if affirmCheckIcon.isHidden == false {
                    //чтобы не перерисовываелся
                    return
                }
                affirmationProgressView.animate(toAngle: 360, duration: 1) { (_) in
                    UIView.transition(with: self.affirmCheckIcon, duration: 0.4,
                                      options: .transitionFlipFromTop,
                                      animations: {
                        self.affirmCheckIcon.isHidden = false
                    })
                    DispatchQueue.main.async {
                        self.affirmationProgressView.isHidden = true
                        self.affirmationProgressView.animate(toAngle: 0, duration: 0, completion: nil)
                    }
                 }
                return
            }
            
            // когда все выполенно (должна стоять именно на этом месте)
            if completedAffirmValue >= taskModel.affiramtionsRepeatCount {
                affirmationsValueLbl.text = ""
                if affirmCheckIcon.isHidden == false {
                    //чтобы не перерисовываелся
                    return
                }
                affirmationProgressView.animate(toAngle: 360, duration: 1) { (_) in
                    UIView.transition(with: self.affirmCheckIcon, duration: 0.4,
                                      options: .transitionFlipFromTop,
                                      animations: {
                        self.affirmCheckIcon.isHidden = false
                    })
                    
                     DispatchQueue.main.async {
                         self.affirmationProgressView.isHidden = true
                         self.affirmationProgressView.animate(toAngle: 0, duration: 0, completion: nil)
                     }
                }
                return
            }
            
//            let progress: Double = Double(completedInDay)/Double(taskModel.availableAffirmationsPerDay)
            let progress: Double = Double(completedInDay)/Double(taskModel.affiramtionsRepeatCount)
            
            let value = 360 * progress
            affirmCheckIcon.isHidden = value == 0
            self.affirmCheckIcon.isHidden = true
            affirmationProgressView.animate(toAngle: value, duration: 1) { (_) in
                //count of left tasks
            }
            let a = taskModel.affiramtionsRepeatCount
            let afTaskValue = a - completedInDay
            affirmationsValueLbl.text = "\(afTaskValue)"

            return
        }
        
        affirmationProgressView.progress = 0
    }
    
    func checkBreathProgress() {
        if let breathValue = UserDefaults.standard.get(key: .taskCountBreath) as? Int {
//            let completedBreathInDay = UserDefaults.standard.get(key: .completedBreathInDay) as? Int ?? 0
            let completedBreathInDay = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
            currentBreathCount = breathValue
            if currentBreathCount == 0 {
                UIView.transition(with: self.breathCheckIcon, duration: 0.4,
                                  options: .transitionFlipFromTop,
                                  animations: {
                    self.breathCheckIcon.isHidden = true
                })
                breathProgressView.animate(toAngle: 0, duration: 1, completion: nil)
                return
            }
            
            let brBlDate = UserDefaults.standard.get(key: .breathTaskBlockDate) as? Date ?? nil
//            if completedBreathInDay >= taskModel.availableBreathPerDay, brBlDate != nil {
            if completedBreathInDay >= taskModel.breathRepeatCount, brBlDate != nil {
                breathValueLbl.text = ""
                if breathCheckIcon.isHidden == false {
                    //чтобы не перерисовываелся
                    return
                }
                breathProgressView.animate(toAngle: 360, duration: 1) { (_) in
                    UIView.transition(with: self.breathCheckIcon, duration: 0.4,
                                      options: .transitionFlipFromTop,
                                      animations: {
                        self.breathCheckIcon.isHidden = false
                    })
                    DispatchQueue.main.async {
                        self.breathProgressView.isHidden = true
                        self.breathProgressView.animate(toAngle: 0, duration: 0, completion: nil)
                    }
                }
                return
            }
            
            // когда все выполенно (должна стоять именно на этом месте)
            if breathValue >= taskModel.breathRepeatCount {
                breathValueLbl.text = ""
                if breathCheckIcon.isHidden == false {
                    //чтобы не перерисовываелся
                    return
                }
                breathProgressView.animate(toAngle: 360, duration: 1) { (_) in
                    UIView.transition(with: self.breathCheckIcon, duration: 0.4,
                                      options: .transitionFlipFromTop,
                                      animations: {
                        self.breathCheckIcon.isHidden = false
                    })
                    DispatchQueue.main.async {
                        self.breathProgressView.isHidden = true
                        self.breathProgressView.animate(toAngle: 0, duration: 0, completion: nil)
                    }
                }
                return
            }
            
//            let progress: Double = Double(completedBreathInDay) / Double(taskModel.availableBreathPerDay)
            let progress: Double = Double(completedBreathInDay) / Double(taskModel.breathRepeatCount)
            let value = 360 * progress
            breathCheckIcon.isHidden = value == 0
            self.breathValueLbl.isHidden = false
            self.breathCheckIcon.isHidden = true
            breathProgressView.animate(toAngle: value, duration: 1) { (_) in
                //count of left tasks
            }
//            let breathTaskValue = taskModel.availableBreathPerDay - completedBreathInDay
            let breathTaskValue = taskModel.breathRepeatCount - completedBreathInDay
            breathValueLbl.text = "\(breathTaskValue)"
            return
        }
         
        breathProgressView.progress = 0
    }
}
