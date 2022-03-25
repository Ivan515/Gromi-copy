//
//  ChangeLanguageViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 4.03.21.
//

import UIKit

class ChangeLanguageViewController: UIViewController {

    @IBOutlet weak var titleLbl: UILabel!
    
    @IBOutlet weak var interfaceTitleLbl: UILabel!
    @IBOutlet weak var mainInterfaceLangView: UIView!
    @IBOutlet weak var intefaceTopView: ViewWithDot!
    @IBOutlet weak var interfaceBotView: ViewWithDot!
    
    @IBOutlet weak var affirmLangTitleLbl: UILabel!
    @IBOutlet weak var mainAffirmView: UIView!
    @IBOutlet weak var affirmLangTopView: ViewWithDot!
    @IBOutlet weak var affirmLangBotView: ViewWithDot!
    
    private var isFirst = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        mainInterfaceLangView.configureShadow()
        mainAffirmView.configureShadow()
        isFirst = false
    }

}


extension ChangeLanguageViewController {
    func configure() {
        view.backgroundColor = .mainColor
        mainInterfaceLangView.baseConfig()
        mainAffirmView.baseConfig()
        
        titleLbl.configure(config: .viewControllerTitle)
        titleLbl.text = "Change_language".localized
        
        interfaceTitleLbl.configure(config: .descr)
        interfaceTitleLbl.text = "Interface_language".localized
        
        affirmLangTitleLbl.configure(config: .descr)
        affirmLangTitleLbl.text = "Affirmation_language".localized
        
        let currentLang = UserDefaults.standard.get(key: .appLanguage) as? String
        
        intefaceTopView.set(title: "English", isEnabled: currentLang == "en") {
            //set en app lang
            AnalyticsManager.shared.logEvent(name: "Settings", properties: ["Language": "Change to English"])
            UserDefaults.standard.save(value: "en", key: .appLanguage)// get(key: .appLanguage)
            UserDefaults.standard.synchronize()
            self.intefaceTopView.changeDot(isEnabled: true)
            self.interfaceBotView.changeDot(isEnabled: false)
            NotificationCenter.default.post(name: .languageChanged, object: nil)
            self.configure()
        }
        
        interfaceBotView.set(title: "Russian", isEnabled: currentLang == "ru") {
            //set en app lang
            AnalyticsManager.shared.logEvent(name: "Settings", properties: ["Language": "Change to Russian"])
            UserDefaults.standard.save(value: "ru", key: .appLanguage)
            UserDefaults.standard.synchronize()
            self.intefaceTopView.changeDot(isEnabled: false)
            self.interfaceBotView.changeDot(isEnabled: true)
            NotificationCenter.default.post(name: .languageChanged, object: nil)
            self.configure()
        }
        
        intefaceTopView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        interfaceBotView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
        
        
        let selectedId = UserDefaults.standard.get(key: .selectedVoiceId) as! String
        affirmLangTopView.set(title: "English", isEnabled: selectedId.contains("en")) {
            //set en affirm lang
            self.affirmLangTopView.changeDot(isEnabled: true)
            self.affirmLangBotView.changeDot(isEnabled: false)
            UserDefaults.standard.save(value: "en1", key: .selectedVoiceId)
            UserDefaults.standard.synchronize()
        }
        
        affirmLangBotView.set(title: "Russian", isEnabled: selectedId.contains("ru")) {
            //set ru affirm lang
            self.affirmLangTopView.changeDot(isEnabled: false)
            self.affirmLangBotView.changeDot(isEnabled: true)
            UserDefaults.standard.save(value: "ru1", key: .selectedVoiceId)
            UserDefaults.standard.synchronize()
        }
        
        affirmLangTopView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        affirmLangBotView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
        
    }
}
