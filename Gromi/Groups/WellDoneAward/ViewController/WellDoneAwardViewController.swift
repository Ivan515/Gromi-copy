//
//  WellDoneAwardViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 6.12.21.
//

import UIKit

class WellDoneAwardViewController: UIViewController {

    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var btnView: UIView!
    @IBOutlet weak var actionBtn: UIButton!
    @IBOutlet weak var lineView: UIView!
    @IBOutlet weak var seedCountLbl: UILabel!
    
    var breathModel: BreathBaseModel?
    var affirmationModel: AffirmationModel?
    var isTask = false

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        
        AnalyticsManager.shared.logEvent(name: "ExpirimentAwardGroupA", properties: ["Award": "true"]) // Analytycs#
    }
    
    @IBAction func doneAction(_ sender: Any) {
        NotificationCenter.default.post(name: .seedsUpdate, object: nil)
        NotificationCenter.default.post(name: .updateTracker, object: nil)
        
//        self.view.window!.rootViewController?.dismiss(animated: true, completion: nil)
//        if isTask { return }
        if let model = affirmationModel {
//            AnalyticsManager.shared.logEvent(name: "Affirmations", properties: [model.title.name: "Done"])
            AnalyticsManager.shared.logEvent(name: "Affirmations", properties: ["Task": "Done"]) //Analytycs#
        }
        if let model = breathModel {
//            AnalyticsManager.shared.logEvent(name: "Breath", properties: [model.name: "Done"])
            AnalyticsManager.shared.logEvent(name: "Breath", properties: ["Task": "Done"]) //Analytycs#
        }
        dismiss(animated: true) {
            UIApplication.topViewController()?.tabBarController?.setTabBar(hidden: false)
            UIApplication.topViewController()?.navigationController?.popToRootViewController(animated: true)
        }
        
    }
}

extension WellDoneAwardViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        btnView.configureShadow()
        
        lineView.layer.borderWidth = 1
        lineView.layer.borderColor = UIColor.white.withAlphaComponent(0.4).cgColor
        lineView.backgroundColor = UIColor.white.withAlphaComponent(0.2)
        
        seedCountLbl.font = UIFont.systemFont(ofSize: 24, weight: .medium)
        seedCountLbl.textColor = UIColor().hex("11AF39")
        seedCountLbl.text = "+3"
        let currentValue = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        UserDefaults.standard.save(value: currentValue + 3, key: .seedsCount)
        let inDayValue = UserDefaults.standard.get(key: .seedsInDay) as? Int ?? 0
        UserDefaults.standard.save(value: inDayValue + 3, key: .seedsInDay)
        
//        lineView.configureSmallShadow()
        
        mainView.backgroundColor = .mainColor
        mainView.makeCorners(radius: 18)
        mainView.layer.borderWidth = 1
        mainView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        mainView.makeShadow(shadowColor: UIColor().hex("3E4857").withAlphaComponent(0.21))
        mainView.layer.borderWidth = 1
        mainView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        
        titleLbl.configure(config: .viewControllerTitle)
        titleLbl.text = "Well_done".localized
        
        descrLbl.configure(config: .descr)
        
        actionBtn.baseConfig()
        actionBtn.setTitleColor(UIColor.textMainColor.withAlphaComponent(0.7), for: .disabled)
        actionBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        
        actionBtn.isEnabled = true
        
        actionBtn.setTitle("Done".localized, for: .normal)
        
        imgView.image = R.image.seedNew()
        
        if let model = affirmationModel {
            let text = isTask ? "Listened_affirmation2".localized(arguments: [model.title.name.localized]) : "Simple_affirmation_text".localized
            descrLbl.text = text
            descrLbl.changeTextColor(ofText: model.title.name.localized, with: .affirmationsColor)
            descrLbl.changeFont(ofText: model.title.name.localized, with: UIFont.systemFont(ofSize: 15, weight: .semibold))
            
            actionBtn.setTitleColor(.affirmationsColor, for: .normal)
        }
        if let model = breathModel {
            let text = isTask ? "You_breath_session2".localized(arguments: [model.name.localized]) : "Simple_breath_text".localized
            descrLbl.text = text
            
            descrLbl.changeTextColor(ofText: model.name.localized, with: .breathColor)
            descrLbl.changeFont(ofText: model.name.localized, with: UIFont.systemFont(ofSize: 15, weight: .semibold))
            
            actionBtn.setTitleColor(.breathColor, for: .normal)
        }
    }
    
    func set(breathModel: BreathBaseModel? = nil, affirmationModel: AffirmationModel? = nil) {
        self.breathModel = breathModel
        self.affirmationModel = affirmationModel
    }
    
}


