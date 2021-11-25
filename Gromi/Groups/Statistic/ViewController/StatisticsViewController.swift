//
//  StatisticsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 18.02.21.
//

import UIKit
import KDCircularProgress
import TPKeyboardAvoiding

class StatisticsViewController: UIViewController {

//    @IBOutlet weak var segmentView: CustomSegmentSelector!
//    @IBOutlet weak var dateSelectorView: DateSelectorView!
    
//    @IBOutlet weak var affirmationStatisticView: StatisticView!
//    @IBOutlet weak var breathStatView: StatisticView!
//    @IBOutlet weak var bottomView: TotalProgressView!
//    @IBOutlet weak var bottBackView: UIView!
    
    @IBOutlet weak var scrollView: TPKeyboardAvoidingScrollView!
    @IBOutlet weak var mainStackView: UIStackView!
    
//    @IBOutlet weak var commingSoon: CommingSoon!
//    @IBOutlet weak var blurView: UIView!
    
    var totalTreeView: TotalTreesView!
    var afStatView: StatisticView!
    var brStatView: StatisticView!
    var totalView: TotalProgressView!
    
    var affirmationViewModel: AffirmationViewModel!
    var breathViewModel: BreathViewModel!
    
    private var isFrirstLaunch = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateViews()
    }
    
    func addNotification() {
        NotificationCenter.default.addObserver(self,selector: #selector(changeLanguage), name: .languageChanged, object: nil)
    }
    
    @objc func changeLanguage() {
        title = "Progress".localized
        tabBarItem.title = "Progress".localized
        if isFrirstLaunch {return}

//        affirmationStatisticView.configureTexts()
//        breathStatView.configureTexts()
//        bottomView.configureText()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFrirstLaunch == false {return}
//        bottBackView.baseConfig()
//        bottBackView.configureShadow()

        isFrirstLaunch = false
    }

}

extension StatisticsViewController {
    func configure() {
        title = "Progress".localized
        view.backgroundColor = .mainColor
        makeViews()
        
        
//        affirmationStatisticView.set(model: affirmationViewModel)
//        breathStatView.set(model: breathViewModel)
        
//        let afTime = UserDefaults.standard.get(key: .affirmationsTaskSeconds) as? Int ?? 0
//        let brTime = UserDefaults.standard.get(key: .breathTaskSeconds) as? Int ?? 0
//
//        configureAF(afTime: afTime)
//        configureBR(brTime: brTime)
//
//        bottomView.set(afDurationSeconds: afTime, brDurationSeconds: brTime)

        //        bottomView.layer.cornerRadius = 20
//        bottBackView.layer.cornerRadius = 20

//        bottomView.backgroundColor = .red
//        bottomView.layer.cornerRadius = 20
    }
    
    func makeViews() {
        mainStackView.spacing = 20
        
        totalTreeView = TotalTreesView()
        mainStackView.addArrangedSubview(totalTreeView)
        
        afStatView = StatisticView()
        mainStackView.addArrangedSubview(afStatView)
        
        brStatView = StatisticView()
        
        mainStackView.addArrangedSubview(brStatView)
        
        totalView = TotalProgressView()
        mainStackView.addArrangedSubview(totalView)
    }
    
    func updateViews() {
        let allTrees = DatabaseManager.shared.getAllCompletedTasks().count
        let allDead = DatabaseManager.shared.getAllDeadTasks().count
        totalTreeView.setData(all: allTrees, dead: allDead)
        
        let afTime = UserDefaults.standard.get(key: .totalAfSeconds) as? Int ?? 0
        let brTime = UserDefaults.standard.get(key: .totalBrSeconds) as? Int ?? 0
        
        afStatView.set(model: AffirmationViewModel())
        let afTimeString = afTime.convertSecondsForStatistic()
        let times = UserDefaults.standard.get(key: .totalAfDone) as? Int ?? 0
        afStatView.setData(timeString: afTimeString, times: times)
        
        brStatView.set(model: BreathViewModel())
        let brTimeString = brTime.convertSecondsForStatistic()
        let brTimes = UserDefaults.standard.get(key: .totalBrDone) as? Int ?? 0
        brStatView.setData(timeString: brTimeString, times: brTimes)
        
        totalView.set(afDurationSeconds: afTime, brDurationSeconds: brTime)
    }
}

