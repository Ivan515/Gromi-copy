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
    func openAffirmationTask(isOnboard: Bool)
    func openBreathTask(isOnboard: Bool)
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
    
    @IBOutlet weak var affirmCheckIcon: UIImageView!
    @IBOutlet weak var breathCheckIcon: UIImageView!
    
    @IBOutlet weak var viewForAnimation: UIView!
    @IBOutlet weak var taskNameLbl: UILabel!
    
    @IBOutlet weak var currentTaskLbl: UILabel!
    @IBOutlet weak var currentTaskDescrLbl: UILabel!
    
    @IBOutlet weak var gifImageView: UIImageView!
    
    @IBOutlet weak var growNewView: UIView!
    @IBOutlet weak var grwoNewBtn: UIButton!
    
    @IBOutlet weak var affirmNameView: UIView!

    private var isFirst = true
    
    var delegate: MainActivityDelegate?
    
    private var progressAffirmation: KDCircularProgress!
    private var progressBreath: KDCircularProgress!
    
    private var taskModel: TaskModel!
    
    private var currentAffirmationCount = 0
    private var currentBreathCount = 0
    
    private let taskManager = TaskManager.shared
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
        
//        NotificationCenter.default.addObserver(self, selector: #selector(progressChangedAction), name: .progressChanged, object: nil)
        
        mainBackView.makeSmallShadowOnBottom(shadowColor: UIColor().hex("8A9BBD").withAlphaComponent(0.38))
    
        let affirmTap = UITapGestureRecognizer(target: self, action: #selector(affirmTapAction))
        progressAffirmation = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
        progressAffirmation.addGestureRecognizer(affirmTap)
        addSubview(progressAffirmation)
        
        let breathTap = UITapGestureRecognizer(target: self, action: #selector(breathTapAction))
        progressBreath = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
        progressBreath.addGestureRecognizer(breathTap)
        addSubview(progressBreath)
                
        gifImageView.makeRound()
        titleLbl.isHidden = true
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        configureProgressView(progressView: progressAffirmation, centerView: backAffirmationsView, fillColor: #colorLiteral(red: 1, green: 0.434017539, blue: 0, alpha: 1))
        configureProgressView(progressView: progressBreath, centerView: backBreathView, fillColor: #colorLiteral(red: 0, green: 0.4710169435, blue: 1, alpha: 1))
        
//        progressAffirmation.progress = 0.0
//        progressBreath.progress = 0.0
        isFirst = false
    }
    
    @IBAction func taskActionAction(_ sender: Any) {
        delegate?.openTasks()
    }
    
    @IBAction func imageTapAction(_ sender: Any) {
        delegate?.openTaskDetails()
    }
    
    @IBAction func growNewAction(_ sender: Any) {
        UIApplication.topViewController()?.tabBarController?.selectedIndex = 2
    }
    
    func set(model: TaskModel?) {
        guard let model = model else {
            return
        }

        taskModel = model
        affirmationsValueLbl.text = "\(model.affiramtionsRepeatCount)"
        breathValueLbl.text = "\(model.breathRepeatCount)"
    
        
        currentTaskLbl.isHidden = false
        currentTaskDescrLbl.isHidden = true
        
        currentTaskLbl.text = model.treeModel!.name
        
        
        
        if model.isComplete {
            backBreathView.isHidden = true
            backAffirmationsView.isHidden = true
            affirmNameView.isHidden = true
            growNewView.isHidden = false
//            progressBreath.removeFromSuperview()
//            progressAffirmation.removeFromSuperview()
            progressBreath.isHidden = true
            progressAffirmation.isHidden = true
        } else {
            backBreathView.isHidden = false
            backAffirmationsView.isHidden = false
            affirmNameView.isHidden = false
            growNewView.isHidden = true
            
            progressBreath.isHidden = false
            progressAffirmation.isHidden = false
//            let affirmTap = UITapGestureRecognizer(target: self, action: #selector(affirmTapAction))
//            progressAffirmation = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
//            progressAffirmation.addGestureRecognizer(affirmTap)
//            addSubview(progressAffirmation)
//
//            let breathTap = UITapGestureRecognizer(target: self, action: #selector(breathTapAction))
//            progressBreath = KDCircularProgress(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
//            progressBreath.addGestureRecognizer(breathTap)
//            addSubview(progressBreath)
        }
        
        checkAffirmationProgress()
        checkBreathProgress()
        
        checkTaskStatus()
        
        checkTaskName()
    }
    
    func checkTaskName() {
        let affirmFileName = UserDefaults.standard.get(key: .selectedAffirmationFileName) as? String
        let afModel = Affirmations_Array.first(where: {$0.fileName.rawValue == affirmFileName})
        taskNameLbl.text = afModel?.title.name.localized // model.treeModel.name //affirm name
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
   
    @objc func affirmTapAction() {
        delegate?.openAffirmationTask(isOnboard: false)
    }
    
    @objc func breathTapAction() {
        delegate?.openBreathTask(isOnboard: false)
    }
    
    @objc func progressChangedAction() {
        checkTaskName()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.checkAffirmationProgress()
            self.checkBreathProgress()
            self.checkTaskStatus()
        }
    }
    
    func reloadAffirmationName() {
        checkTaskName()
    }
}

extension MainActivityTableCell {
    func configure() {
        growNewView.isHidden = true
        taskNameLbl.text = "No_tree".localized
        affirmationsValueLbl.text = "-"
        breathValueLbl.text = "-"
        currentTaskDescrLbl.text = ""
        currentTaskDescrLbl.text = ""
        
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
        
        affirmCheckIcon.isHidden = true
        breathCheckIcon.isHidden = true
        
        grwoNewBtn.setTitle("Grow_new".localized, for: .normal)
    }
    
    func configureTexts() {
        affirmationsLbl.text = "Affirmations".localized
        breathLbl.text = "Breath".localized
        titleLbl.text = "Choose_a_tree".localized
    }
}


extension MainActivityTableCell {
    func checkAffirmationProgress() {
        if let affirmValue = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int {
            currentAffirmationCount = affirmValue
            if currentAffirmationCount == 0 {
                affirmCheckIcon.isHidden = true
                progressAffirmation.animate(toAngle: 0, duration: 1, completion: nil)
                return
            }
            if affirmValue >= taskModel.affiramtionsRepeatCount {
                affirmationsValueLbl.text = ""
                progressAffirmation.animate(toAngle: 360, duration: 1) { (_) in
                    self.affirmCheckIcon.isHidden = false
                }
                return
            }
            let progress: Double = Double(affirmValue)/Double(taskModel.affiramtionsRepeatCount)
            let value = 360 * progress
            progressAffirmation.animate(toAngle: value, duration: 1) { (_) in
                //count of left tasks
                self.affirmCheckIcon.isHidden = true
            }
//            progressAffirmation.progress = progress
            return
        }
        
        progressAffirmation.progress = 0
    }
    
    func checkBreathProgress() {
        if let breathValue = UserDefaults.standard.get(key: .taskCountBreath) as? Int {
            currentBreathCount = breathValue
            if currentBreathCount == 0 {
                breathCheckIcon.isHidden = true
                progressBreath.animate(toAngle: 0, duration: 1, completion: nil)
                return
            }
            if breathValue >= taskModel.breathRepeatCount {
                breathValueLbl.text = ""
                progressBreath.animate(toAngle: 360, duration: 1) { (_) in
                    self.breathCheckIcon.isHidden = false
                }
                return
            }
            let progress: Double = Double(breathValue) / Double(taskModel.breathRepeatCount)
            let value = 360 * progress
            progressBreath.animate(toAngle: value, duration: 1) { (_) in
                //count of left tasks
                self.breathValueLbl.isHidden = false
                self.breathCheckIcon.isHidden = true
            }
//            progressBreath.progress = progress
            return
        }
         
        progressBreath.progress = 0
    }
    
    func checkTaskStatus() {
        guard let localTaskObj = AllTasksArray.first(where: {$0.id == taskModel.id}) else {return}
        let gifsArr = taskManager.getGifs(model: localTaskObj)
        print("\n\n\n\n")
        print(gifsArr)
        print("\n\n\n\n")
        for (index, m) in gifsArr.enumerated() {
            if index == 0 {
                self.gifImageView.image = UIImage.gif(url: m!.absoluteString)
            }
            if index == 1 {
                let ping =  1.2
                DispatchQueue.main.asyncAfter(deadline: .now() + ping) {
                    self.gifImageView.image = UIImage.gif(url: m!.absoluteString)
                }
            }
            if index == 2 {
                let ping = taskModel.treeModel!.stageCount == 3 ? 3.6 : 1.2
                DispatchQueue.main.asyncAfter(deadline: .now() + ping) {
                    self.gifImageView.image = UIImage.gif(url: m!.absoluteString)
                }
            }
            
//            if index == taskModel.treeModel!.stageCount - 1 {
            //3 гифки только после выполения всего задания
            if gifsArr.count == 3, index == 2 {
                let ping = 3.6
                DispatchQueue.main.asyncAfter(deadline: .now() + ping) {
                    self.gifImageView.image = UIImage.gif(url: m!.absoluteString)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        NotificationCenter.default.post(name: .showTaskComplete, object: nil)
                    }
                }
            }
        }

    }
}

