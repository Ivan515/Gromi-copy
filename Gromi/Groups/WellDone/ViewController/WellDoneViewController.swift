//
//  WellDoneViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 21.07.21.
//

import UIKit

class WellDoneViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var btnView: UIView!
    @IBOutlet weak var actionBtn: UIButton!
    
    var breathModel: BreathBaseModel?
    var affirmationModel: AffirmationModel?
    var isTask = false

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        
        AnalyticsManager.shared.logEvent(name: "ExpirimentAwardBaseLine", properties: ["Award": "false"]) //Analytycs#
    }
    
    @IBAction func doneAction(_ sender: Any) {
        NotificationCenter.default.post(name: .updateTracker, object: nil)
        self.view.window!.rootViewController?.dismiss(animated: true, completion: nil)
        if isTask { return }
        if let model = affirmationModel {
//            AnalyticsManager.shared.logEvent(name: "Affirmations", properties: [model.title.name: "Done"])
            AnalyticsManager.shared.logEvent(name: "Affirmations", properties: ["Task": "Done"]) //Analytycs#
        }
        if let model = breathModel {
//            AnalyticsManager.shared.logEvent(name: "Breath", properties: [model.name: "Done"])
            AnalyticsManager.shared.logEvent(name: "Breath", properties: ["Task": "Done"]) //Analytycs#
        }
        
    }
}

extension WellDoneViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        btnView.configureShadow()
        
        mainView.backgroundColor = .mainColor
        mainView.makeCorners(radius: 18)
        mainView.layer.borderWidth = 1
        mainView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        mainView.makeShadow(shadowColor: UIColor().hex("3E4857").withAlphaComponent(0.21))
        
        titleLbl.configure(config: .viewControllerTitle)
        titleLbl.text = "Well_done".localized
        
        descrLbl.configure(config: .descr)
//        descrLbl.text = "".localized
        
        actionBtn.baseConfig()
        actionBtn.setTitleColor(.titleTextColor, for: .normal)
        actionBtn.setTitleColor(UIColor.textMainColor.withAlphaComponent(0.7), for: .disabled)
        
        actionBtn.isEnabled = true
        
        actionBtn.setTitle("Done".localized, for: .normal)
        
        if let model = affirmationModel {
            imgView.image = model.image
            let text = isTask ? "Listened_affirmation".localized(arguments: [model.title.name.localized]) : "Simple_affirmation_text".localized
            descrLbl.text = text
        }
        if let model = breathModel {
            imgView.image = model.image
            let text = isTask ? "You_breath_session".localized(arguments: [model.name.localized]) : "Simple_breath_text".localized
            descrLbl.text = text
        }
    }
    
    func set(breathModel: BreathBaseModel? = nil, affirmationModel: AffirmationModel? = nil) {
        self.breathModel = breathModel
        self.affirmationModel = affirmationModel
    }
    
}


