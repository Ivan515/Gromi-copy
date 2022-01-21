//
//  NotificationAccessViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 11.10.21.
//

import UIKit

class NotificationAccessViewController: UIViewController {
    
    @IBOutlet weak var titleLbl1: UILabel!
    @IBOutlet weak var descrLbl1: UILabel!
    @IBOutlet weak var newImgView: UIImageView!
    
    @IBOutlet weak var topImg: UIImageView!
    @IBOutlet weak var backMainView: UIView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var smailImg: UIImageView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet var circles: [CircleView]!
    @IBOutlet var infoLbls: [UILabel]!
    @IBOutlet weak var btnView: UIView!
    @IBOutlet weak var actionBtn: UIButton!
    @IBOutlet weak var botBtn: UIButton!
    
    @IBOutlet weak var mainStackView: UIStackView!
    
    @IBOutlet weak var botConstraint: NSLayoutConstraint!
    @IBOutlet weak var textTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var textBotConstraint: NSLayoutConstraint!
    @IBOutlet weak var titleTopConstraint: NSLayoutConstraint!
    
    private var isFirst = true
    
    var isExp = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        btnView.configureSmallShadow()
        if isExp == false {
            backMainView.configureSmallShadow()
        }
        isFirst = false
    }
    
    @IBAction func btnAction(_ sender: Any) {
        UserDefaults.standard.save(value: true, key: .pushPermissionShowed)
        let appDel = UIApplication.shared.delegate as! AppDelegate
        appDel.requestAuthForLocalNotifications { isOn in
            UserDefaults.standard.save(value: isOn, key: .pushIsEnabled)
            UserDefaults.standard.save(value: isOn, key: .seedsReminderPushIsOn)
            UserDefaults.standard.save(value: isOn, key: .treeReminderPushIsOn)
            DispatchQueue.main.async {
                self.openMotivationVC()
            }
        }
    }
    
    func openMotivationVC() {
//        let motivationVC = MotivationViewController.loadFromNib()
//        motivationVC.modalPresentationStyle = .overFullScreen
//        navigationController?.pushViewController(motivationVC, animated: true)
//        present(motivationVC, animated: true, completion: nil)
        openTaskDetails()
    }
    
    
    func openTaskDetails() {
        let vc = TaskDetailsViewController.loadFromNib()
        vc.set(model: AllTasksArray.first!)
        vc.isCompleted = false
        vc.isOnboard = true
        vc.modalPresentationStyle = .overCurrentContext
//        present(vc, animated: true, completion: nil)
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension NotificationAccessViewController {
    func configure() {
        view.backgroundColor = .mainColor
        actionBtn.baseConfig()
        isExp ? expState() : defState()
        
        btnView.baseConfig()
//        actionBtn.setTitleColor(UIColor.btnTextMainColor.withAlphaComponent(0.7), for: .disabled)
       

        actionBtn.setTitle("OnboardNotificationMainBtnText".localized, for: .normal)
        botBtn.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
//        botBtn.titleLabel?.textColor = .red//.textMainColor
        botBtn.setTitleColor(.textMainColor, for: .normal)
        botBtn.setTitle("OnboardNotificationBotBtnText".localized, for: .normal)
        
        titleLbl1.configure(config: .viewControllerTitle)
        titleLbl1.text = "Enable_push".localized
        
        descrLbl1.configure(config: .onboardDescr)
        descrLbl1.text = "Reminder_descr".localized
    }
    
    func expState() {
        titleLbl1.isHidden = false
        descrLbl1.isHidden = false
        newImgView.isHidden = false
        
        topImg.isHidden = true
        backMainView.isHidden = true
        mainView.isHidden = true
        smailImg.isHidden = true
        
        actionBtn.backgroundColor = UIColor().hex("007AFF")
        actionBtn.setTitleColor(.white, for: .normal)
    }
    
    func defState() {
        titleLbl1.isHidden = true
        descrLbl1.isHidden = true
        newImgView.isHidden = true

        topImg.isHidden = false
        backMainView.isHidden = false
        mainView.isHidden = false
        smailImg.isHidden = false
        
        configureConstraint()
        mainView.backgroundColor = .mainColor
        circles.forEach({$0.set(color: UIColor().hex("007AFF"))})
        topImg.image = R.image.notificationIcon()
        smailImg.image = R.image.smile()
        
        actionBtn.mainConfig(title: "Continue".localized)
        actionBtn.backgroundColor = .mainColor
        
        
        
        titleLbl.font = UIFont.systemFont(ofSize: 54, weight: .heavy)
        titleLbl.textColor = UIColor().hex("007AFF")
        titleLbl.text = "95%"
                
        let infoText = ["OnboardNotificationText1".localized,
                        "OnboardNotificationText2".localized,
                        "OnboardNotificationText3".localized]
        descrLbl.text = "OnboardNotificationTitle".localized
        for (index, lbl) in infoLbls.enumerated() {
            lbl.text = infoText[index]
            lbl.font = UIFont.systemFont(ofSize: 14, weight: .medium)
            lbl.textColor = UIColor().hex("3E4857")
            lbl.sizeToFit()
        }
        mainStackView.distribution = .fill
        
        
        descrLbl.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        descrLbl.textColor = UIColor().hex("23314B")
    }
    
    func configureConstraint() {
        mainStackView.spacing =  SCREEN_SIZE.height > 800 ? 29 : 19
        botConstraint.constant = SCREEN_SIZE.height > 800 ? 200 : 140
        textBotConstraint.constant = SCREEN_SIZE.height > 800 ? 38 : 23
        textTopConstraint.constant = SCREEN_SIZE.height > 800 ? 32 : 20
        titleTopConstraint.constant = SCREEN_SIZE.height > 800 ? 26 : 11
    }
}
