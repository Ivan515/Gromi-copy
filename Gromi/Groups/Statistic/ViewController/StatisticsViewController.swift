//
//  StatisticsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 18.02.21.
//

import UIKit
import KDCircularProgress

class StatisticsViewController: UIViewController {

    @IBOutlet weak var segmentView: CustomSegmentSelector!
    @IBOutlet weak var dateSelectorView: DateSelectorView!
    @IBOutlet weak var topStatisticView: StatisticView!
    @IBOutlet weak var breathStatView: StatisticView!
    @IBOutlet weak var bottomView: TotalProgressView!
    @IBOutlet weak var bottBackView: UIView!
    
    var affirmationViewModel: AffirmationViewModel!
    var breathViewModel: BreathViewModel!
    
    private var isFrirstLaunch = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        NotificationCenter.default.addObserver(self,selector: #selector(changeLanguage), name: .languageChanged, object: nil)
    }
    
    @objc func changeLanguage() {
        title = "Progress".localized
        segmentView.configure()
        topStatisticView.configureTexts()
        breathStatView.configureTexts()
        bottomView.configureText()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
//        configureAllShadow()
        if isFrirstLaunch == false {return}
        bottBackView.baseConfig()
        bottBackView.configureShadow()
        isFrirstLaunch = false
    }

}

extension StatisticsViewController {
    func configure() {
        title = "Progress".localized
        view.backgroundColor = .mainColor
        
        affirmationViewModel = AffirmationViewModel()
        breathViewModel = BreathViewModel()
        
        topStatisticView.set(model: affirmationViewModel)
        breathStatView.set(model: breathViewModel)
    }
}

