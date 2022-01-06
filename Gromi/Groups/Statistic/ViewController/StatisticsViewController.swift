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
    
    private var profile: ProfileModel? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        DatabaseManager.shared.updateLocalProfile()
        profile = DatabaseManager.shared.getProfile()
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
        
        let afTime = profile?.affirmationsDuration ?? 0
        let brTime = profile?.breathDuration ?? 0
        
        afStatView.set(model: AffirmationViewModel())
        let afTimeString = profile?.affirmationsDuration.convertSecondsForStatistic() ?? ""
//        let times = UserDefaults.standard.get(key: .totalAfDone) as? Int ?? 0
        let times = profile?.affirmationSessions ?? 0
        afStatView.setData(timeString: afTimeString, times: times)
        
        brStatView.set(model: BreathViewModel())
        let brTimeString = profile?.breathDuration.convertSecondsForStatistic() ?? ""
//        let brTimes = UserDefaults.standard.get(key: .totalBrDone) as? Int ?? 0
        let brTimes = profile?.breathSessions ?? 0
        brStatView.setData(timeString: brTimeString, times: brTimes)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.totalView.set(afDurationSeconds: afTime, brDurationSeconds: brTime)
        }
    }
}

