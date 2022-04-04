//
//  MainViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit
import StoreKit
import Appodeal

class MainViewController: UIViewController {

//    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var mainView: MainTreeView!
    
    @IBOutlet weak var trackerView: MainViewTracker!
//    @IBOutlet weak var rectangleBtnsView: RectangleBtnsView!
    
    @IBOutlet weak var treeOfferView: TreeOfferView!
    
    @IBOutlet weak var counterLbl: UILabel!
    @IBOutlet weak var counterImg: UIImageView!
    @IBOutlet weak var counterDotImg: UIImageView!
    @IBOutlet weak var premiumCrown: UIImageView!
    
    var router: MainVcRouter!
//    private var counterLbl: UILabel!
    
    var isNeedToCheckProgress = false
    
    var isTrackerExpiriment = false
    
    private var progressTask: TaskModel?
    private var isHaveSeedsToCollect = false
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        progressTask = DatabaseManager.shared.getInProgressTask()
        configure()
        NotificationCenter.default.addObserver(self, selector: #selector(changeLanguage), name: .languageChanged, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(onboardEndedAction), name: .onboardEnded, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(progressChangedAction), name: .progressChanged, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(progressBreathChanged), name: .progressBreathChanged, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(showTaskComplete), name: .showTaskComplete, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(reloadWithCompleteTask), name: .taskIsDone, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(reloadAffirmationName), name: .affirmationFileChanged, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(seedsUpdate), name: .seedsUpdate, object: nil)

        NotificationCenter.default.addObserver(self, selector: #selector(remoteConfigUpdate), name: .remoteConfigUpdate, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(updateTracker), name: .updateTracker, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(rateUS), name: .rateUs, object: nil)
            
        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
//            let vc = CollectAllViewController()
//            vc.modalPresentationStyle = .overCurrentContext
//            vc.modalTransitionStyle = .crossDissolve
//            self.tabBarController?.present(vc, animated: true, completion: nil)
//        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        progressTask = DatabaseManager.shared.getInProgressTask() ?? DatabaseManager.shared.getLastCompletedTask()
        
        navigationController?.setNavigationBarHidden(true, animated: false)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if UIApplication.topViewController() == self {
                self.mainView.set(model: self.progressTask, isTrackerExp: self.isTrackerExpiriment)
                if self.progressTask?.isTreeDead() ?? false {return}
            }
        }
        
        isHaveSeedsToCollect = DatabaseManager.shared.isHaveSeedsToCollect()
        configureCounter()
    }
    
    @objc func rateUS() {
        UserDefaults.standard.save(value: true, key: .rateUsShowed)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            SKStoreReviewController.requestReview()
        }
    }

    @objc func changeLanguage() { 
        title = "MainTitle".localized
        tabBarItem.title = "Main".localized
        
        if let tov = treeOfferView {
            tov.timerAction()
        }
        mainView.configureTexts()
    }
    
    @objc func onboardEndedAction() {
        progressTask = DatabaseManager.shared.getInProgressTask()
        reload()
        
        if UserDefaults.standard.get(key: .pushPermissionShowed) == nil {
            router.openPushPermissions()
            return
        }
        router.openToolTips(state: .affirm)
    }
    
    @objc func paywallClosed() {
        if UserDefaults.standard.get(key: .pushPermissionShowed) == nil {
            router.openPushPermissions()
            return
        }
        router.openToolTips(state: .affirm)
    }
    
    @objc func progressChangedAction() {
        mainView.set(model: progressTask, isTrackerExp: isTrackerExpiriment)
        if progressTask?.isTreeDead() ?? false {return}
        if progressTask?.isComplete ?? false {return}
    }
    
    @objc func progressBreathChanged() {
        isNeedToCheckProgress = true
    }
    
    @objc func showTaskComplete() {
        if UIApplication.topViewController() != self {
            UIApplication.topViewController()?.dismiss(animated: true, completion: nil)
        }
        guard let localTask = DatabaseManager.shared.getInProgressTask() else {
            enableTabbarItems()
            return
        }
        let taskCount = localTask.affiramtionsRepeatCount + localTask.breathRepeatCount
        let affirmCount: Int = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let breathCount: Int  = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        if taskCount <= (affirmCount + breathCount) {
            let isOnboard = UserDefaults.standard.get(key: .firstCongratulations) as? Bool ?? true
            router.openCongratulations(model: localTask, isOnboard: isOnboard)
            addGrowNewTreeNotification()
            TaskManager.shared.updateSeedCollectionReminder(model: localTask)
        }
    }
    
    @objc func reloadWithCompleteTask() {
        let seedsCount = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        counterLbl.text = "\(seedsCount)"
        progressTask = DatabaseManager.shared.getLastCompletedTask()
        reload()
    }
    
    @objc func reloadAffirmationName() {
        mainView.reloadAffirmationName()
        let m = DatabaseManager.shared.getInProgressTask()
        mainView.set(model: m, isTrackerExp: isTrackerExpiriment)
        if progressTask?.isTreeDead() ?? false {return}
    }
    
    @objc func seedsUpdate() {
        let seedsCount = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        counterLbl.text = "\(seedsCount)"
        updateTracker()
    }
    
    func addGrowNewTreeNotification() {
        let date = Date()
        let notificationDate = Calendar.current.date(byAdding: .minute, value: PUSH_NEW_TREE_TIME_LAG, to: date)!
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        appDelegate.removePendingNotification(type: .treeReminders)
        appDelegate.removePendingNotification(type: .newTree)
//        appDelegate.configureLocalNotifications(type: .newTree, date: notificationDate, repeats: true)
        let text = PushType.newTree.makeLocalizedText(model: (progressTask ?? AllTasksArray.first!))
        UserDefaults.standard.save(value: text.title, key: .newTreePushTitle1)
        appDelegate.configureLocalNotifications(type: .newTree, date: notificationDate, repeats: true, title: text.title, text: text.text)
    }
    
    func reload() {
        mainView.set(model: progressTask, isTrackerExp: isTrackerExpiriment)
        updateTracker()
        if progressTask?.isTreeDead() ?? false {return}
        if progressTask?.isComplete ?? false {return}
        
    }
    
}

extension MainViewController {
    func configure() {
        router = MainVcRouter(vc: self)
        title = "MainTitle".localized
        tabBarItem.title = "Main".localized
        view.backgroundColor = .mainColor
        configureView()
        checkForOnboarding()
        checkForLoading()
        
        
        trackerView.set(delegate: self, isShow: isTrackerExpiriment)
        if let tov = treeOfferView {
            tov.delegate = self
        }
    }
    
    func checkForLoading() {
        if UserDefaults.standard.get(key: .needToUseRemoteConfing) as? Bool ?? false {
            if UIApplication.topViewController() != self {return}
            let vc = LoadingMainViewController.loadFromNib()
            vc.modalPresentationStyle = .fullScreen
            vc.modalTransitionStyle = .crossDissolve
            present(vc, animated: false, completion: nil)
        }
    }
        
    func configureView() {
        mainView.delegate = self
        mainView.deadBtnsDelegate = self
        mainView.configureTexts()
    }
    
    func configureCounter() {
        let seedsCount = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        counterLbl.text = "\(seedsCount)"
        
        counterImg.image = isHaveSeedsToCollect ? R.image.counterViewTap() : R.image.counterView()
        counterDotImg.isHidden = !isHaveSeedsToCollect
        
        let isPrem = UserDefaults.standard.get(key: .premium) as? Bool ?? false
        premiumCrown.isHidden = !isPrem
    }
    
    @objc func didTapOnRightButton() {
        tabBarController?.selectedIndex = 2
    }
    
    @IBAction func seedsAction(_ sender: Any) {
        tabBarController?.selectedIndex = 2
    }
    
    func checkForOnboarding() {
        if RemoteConfigManager.shared.isNeedToHardUpdate() {
            router.openUpdate()
            return
        }
        
        if let _ = UserDefaults.standard.get(key: .isOnboardingDone) as? Bool {
            if UserDefaults.standard.get(key: .pushPermissionShowed) == nil {
                router.openPushPermissions()
                return
            }
            
            if UserDefaults.standard.get(key: .isTooltipDone) == nil,
               let model = progressTask, model.isTreeDead() == false {
                let state: ToolTipState = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0 > 0 ? .breath : .affirm
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
//                    if UIApplication.topViewController() != self {return}
                    self.router.openToolTips(state: state)
                }
                
            }
            return
        }
        router.openOnboard()
    }
    
    func deadTreeOverlayAction() {
        router.openDeadTreeDetails(model: progressTask!)
    }
    
    @objc func remoteConfigUpdate() {
        trackerView.set(delegate: self, isShow: isTrackerExpiriment)
        let isFree = RemoteConfigManager.shared.getBoolValue(.freeUser)
        UserDefaults.standard.save(value: isFree, key: .isFreeUser)
        if UIApplication.topViewController() is OnboardingViewController {
            return
        }
        reload()
        checkForOnboarding()
    }

    @objc func updateTracker() {
        trackerView.reload()
    }
}


// MARK: -
// MARK: - CIRCLE BTNS ACTIONS

extension MainViewController: MainActivityDelegate {
    func treeIsDead() {
        AnalyticsManager.shared.logEvent(name: "Dead_Tree", properties: ["Shown": true]) //Analytycs#
        if let _ = UserDefaults.standard.get(key: .deadOverlayShowed) { return }
        router.openTreeDeadOverlay()
    }
    
    func showResetAlert() {
        let a = alert(title: "Reset_title".localized, message: "Reset_message".localized)
        a.addAction(UIAlertAction(title: "Ok".localizedLowercase, style: .default, handler: nil))
        present(a, animated: true, completion: nil)
    }
    
    // Affirmation circle btn
    func openAffirmationTask(isOnboard: Bool) {
//        Appodeal.showAd(.rewardedVideo, rootViewController: self)
//        Appodeal.setRewardedVideoDelegate(self)
//        return
        
        guard let progressTask = DatabaseManager.shared.getInProgressTask() else {return}
        if let isFreeUserExp = UserDefaults.standard.get(key: .isFreeUser) as? Bool, isFreeUserExp == false { // экспиримент
            let affDoneTasks = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
            if affDoneTasks >= progressTask.affiramtionsRepeatCount {
                //все задания по афирмации готовы
                router.openAfTaskDone()
                return
            }
        }
        
//        if progressTask.checkAfTasksBlocked() {
//            //перерыв между днями
//            let blockMinutes = progressTask.getAfBlockTime()
//            router.openAFUnavailable(time: blockMinutes)
//            return
//        }

//        if progressTask.checkIsBreakTask(mode: .affirmation) {
//            //перерыв между заданиями
//            let blockMinutes = progressTask.getBreakTime(mode: .affirmation)
//            router.openAFUnavailable(time: blockMinutes)
//            return
//        }
        
        router.seeAll(state: .affirmations, isTask: true, isOnboard: isOnboard)
    } 
    
    // Breath circle btn
    func openBreathTask(isOnboard: Bool) {
        let breathDoneTasks = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        if let isFreeUserExp = UserDefaults.standard.get(key: .isFreeUser) as? Bool, isFreeUserExp == false { // экспиримент
            if breathDoneTasks >= progressTask?.breathRepeatCount ?? 0 {
                //все задания по дыханию готовы
                router.openBreathTaskDone()
                return
            }
        }
//        if progressTask?.checkBreathTasksBlocked() ?? false {
//            //перерыв между заданиями дневной
//            let blockMinutes = progressTask?.getBreathBlockTime() ?? 0
//            router.openBreathUnavailable(time: blockMinutes)
//            return
//        }
        
//        if progressTask?.checkIsBreakTask(mode: .breath) ?? false {
//            //перерыв между заданиями
//            let blockMinutes = progressTask?.getBreakTime(mode: .breath) ?? 1
//            router.openAFUnavailable(time: blockMinutes)
//            return
//        }
        router.seeAll(state: .breath, isTask: true, isOnboard: isOnboard)
    }
    
    func openTasks() {
        router.openTasks()
    }
    
    func openTaskDetails(model: TaskModel) {
        guard let t = progressTask else {return}
        router.openTaskDetails(task: t)
    }
}

// MARK: -
// MARK: - Tooltip Delegate

extension MainViewController: ToolTipDelegate {
    func affirmationTooltipAction() {
        router.seeAll(state: .affirmations, isTask: true, isOnboard: true)
    }
    
    func breathToolTipAction() {
        router.seeAll(state: .breath, isTask: true, isOnboard: true)
    }
}

// MARK: -
// MARK: - Onboarding delegate

extension MainViewController: OnboardingDelegate {
    func affirmationIsDone() {
        if UserDefaults.standard.get(key: .isTooltipDone) == nil {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                if UIApplication.topViewController() != self {return}
                self.router.openToolTips(state: .breath)
            }
        }
    }
    
    func breathIsDone() {
        if UserDefaults.standard.get(key: .isTooltipDone) == nil {
            UserDefaults.standard.save(value: true, key: .isTooltipDone)
        }
    }
}

extension MainViewController: MainViewTrackerDelegate {
    func openDetails(state: TrackDetailView.State) {
        router.openTrackDetails(state: state)
    }
}

// MARK: -
// MARK: - AD Appodeal delegate

extension MainViewController: AppodealRewardedVideoDelegate {
    func rewardedVideoWillDismissAndWasFullyWatched(_ wasFullyWatched: Bool) {
        AnalyticsManager.shared.logEvent(name: "Ads", properties: ["Withered tree": "Done"])
        if let t = progressTask {
            makeTreeAlive(model: t)
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.router.openCongratAfterAlive(t: t)
            }
        }
    }
}

extension MainViewController: OfferMainViewDelegate {
    func openOffer() {
        let vc = TreeOfferViewController()
        vc.delegate = self
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
}

extension MainViewController: TreeOfferDelegate {
    func openByedTree() {
        treeOfferView.remove(isBuy: true)
        
        let vc = TaskDetailsViewController()
        if let m = AllTasksArray.first(where: {$0.id == 1000}) {
            vc.set(model: m)
            vc.isCompleted = false
            vc.isNeedTabAfterClose = true
            navigationController?.pushViewController(vc, animated: true)
        }
    }
}

// MARK: -
// MARK: - Alive delegate

extension MainViewController: DeadTreeAdViewControllerDelegate {
    func makeTreeAlive(model: TaskModel) {
        UserDefaults.standard.save(value: Date(), key: .lastTaskDate)
        DatabaseManager.shared.saveInpProgress(task: model)
        progressTask = DatabaseManager.shared.getInProgressTask()
        mainView.set(model: progressTask, isTrackerExp: isTrackerExpiriment)
    }
}

// MARK: -
// MARK: - Dead btns delegate

extension MainViewController: DeadBtnsViewDelegate {
    func showAD() {
        if Appodeal.isReadyForShow(with: .rewardedVideo) {
            AnalyticsManager.shared.logEvent(name: "Ads", properties: ["Withered tree": "Press"])
            Appodeal.showAd(.rewardedVideo, rootViewController: self)
            Appodeal.setRewardedVideoDelegate(self)
            return
        }
        AnalyticsManager.shared.logEvent(name: "Ads", properties: ["Withered tree": "Error"])
        let alert = alert(title: "Wait".localized, message: "VideoDownloading".localized)
        alert.addAction(UIAlertAction(title: "Close".localized, style: .cancel, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    func openPaywall() {
        router.openPaywall()
    }
    
    func makeAlive() {
        if let t = progressTask {
            makeTreeAlive(model: t)
        }
    }
}
