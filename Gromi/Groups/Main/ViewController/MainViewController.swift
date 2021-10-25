//
//  MainViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

class MainViewController: UIViewController {

//    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var mainView: MainTreeView!
    
    
    var router: MainVcRouter!
    private var counterLbl: UILabel!
    
    var isNeedToCheckProgress = false
    
    private var progressTask: TaskModel?
    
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
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
//        tableView.dataSource = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        progressTask = DatabaseManager.shared.getInProgressTask() ?? DatabaseManager.shared.getLastCompletedTask()
        
        let seedsCount = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        counterLbl.text = "\(seedsCount)"
//        tableView.customReload([0,0])
        mainView.set(model: progressTask)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }

    @objc func changeLanguage() {
        title = "MainTitle".localized
        tabBarItem.title = "Main".localized
//        tableView.reloadData()
    }
    
    @objc func onboardEndedAction() {
        progressTask = DatabaseManager.shared.getInProgressTask()
//        let cell = tableView.cellForRow(at: [0,0]) as! MainActivityTableCell
//        cell.set(model: progressTask)
        mainView.set(model: progressTask)
        if UserDefaults.standard.get(key: .pushPermissionShowed) == nil {
            router.openPushPermissions()
            return
        }
        router.openToolTips(state: .affirm)
    }
    
    @objc func progressChangedAction() {
//        tableView.customReload([0,0])
//        tableView.reloadData()
        mainView.set(model: progressTask)
    }
    
    @objc func progressBreathChanged() {
        isNeedToCheckProgress = true
    }
    
    @objc func showTaskComplete() {
        guard let dbTask = DatabaseManager.shared.getInProgressTask(),
              let localTask = AllTasksArray.first(where: {$0.id == dbTask.id}) else {return}
        let taskCount = localTask.affiramtionsRepeatCount + localTask.breathRepeatCount
        let affirmCount: Int = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let breathCount: Int  = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        if taskCount <= (affirmCount + breathCount) {
            let isOnboard = UserDefaults.standard.get(key: .firstCongratulations) as? Bool ?? true
            router.openCongratulations(model: localTask, isOnboard: isOnboard)
            addGrowNewTreeNotification()
            TaskManager.shared.updateSeedCollectionReminder()
        }
    }
    
    @objc func reloadWithCompleteTask() {
        let seedsCount = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        counterLbl.text = "\(seedsCount)"
    }
    
    @objc func reloadAffirmationName() {
//        let cell = tableView.cellForRow(at: [0,0]) as! MainActivityTableCell
//        cell.reloadAffirmationName()
//        cell.set(model: DatabaseManager.shared.getInProgressTask())
        mainView.reloadAffirmationName()
        mainView.set(model: DatabaseManager.shared.getInProgressTask())
    }
    
    @objc func seedsUpdate() {
        let seedsCount = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        counterLbl.text = "\(seedsCount)"
    }
    
    func addGrowNewTreeNotification() {
        let date = Date()
        let notificationDate = Calendar.current.date(byAdding: .minute, value: PUSH_NEW_TREE_TIME_LAG, to: date)!
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        appDelegate.removePendingNotification(type: .treeReminders)
        appDelegate.removePendingNotification(type: .newTree)
        appDelegate.configureLocalNotifications(type: .newTree, date: notificationDate, repeats: true)
    }
    
    func reload() {
        mainView.set(model: progressTask)
    }
    
}

extension MainViewController {
    func configure() {
        router = MainVcRouter(vc: self)
        title = "MainTitle".localized
        tabBarItem.title = "Main".localized
        view.backgroundColor = .mainColor
        configureView()
        configureCounter()
//        configureTable()
        checkForOnboarding()
        
    }
    
//    func configureTable() {
//        tableView.register(cellClass: MainActivityTableCell.self)
//        tableView.register(cellClass: MainCollectionTableCell.self)
//        tableView.tableFooterView = UIView()
//
//        tableView.backgroundColor = .mainColor
//        tableView.separatorStyle = .none
//    }
    
    func configureView() {
        mainView.delegate = self
//        mainView.set(model: progressTask)
         mainView.configureTexts()
    }
    
    func configureCounter() {
//        let viewFN = UIView(frame: CGRect(x: 0, y: 0, width: 73,height: 35))
        let y: CGFloat = SCREEN_SIZE.height > 700 ? 82 : 30
        let viewFN = UIView(frame: CGRect(x: SCREEN_SIZE.width - 100, y: y, width: 73,height: 35))
        viewFN.backgroundColor = .clear
        let button1 = UIButton(frame: viewFN.frame)
        let img = UIImageView(image: R.image.counterView())
        button1.addTarget(self, action: #selector(self.didTapOnRightButton), for: .touchUpInside)
        counterLbl = UILabel(frame: CGRect(x: 0, y: -2, width: viewFN.frame.width - 24, height: viewFN.frame.height ))
        counterLbl.textColor = UIColor().hex("23314B")//.textMainColor
        counterLbl.font = UIFont.systemFont(ofSize: 15, weight: .bold)
        counterLbl.textAlignment = .right
        let seedsCount = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        counterLbl.text = "\(seedsCount)"
        
        viewFN.addSubview(img)
        viewFN.addSubview(counterLbl)
        viewFN.addSubview(button1)
        
//        let rightBarButton = UIBarButtonItem(customView: viewFN)
//        navigationItem.rightBarButtonItem = rightBarButton
        mainView.addSubview(viewFN)
    }
    
    @objc func didTapOnRightButton() {
        tabBarController?.selectedIndex = 2
    }
    
    func checkForOnboarding() {
        if let _ = UserDefaults.standard.get(key: .isOnboardingDone) as? Bool {
            if UserDefaults.standard.get(key: .pushPermissionShowed) == nil {
                router.openPushPermissions()
                return
            }
            
            if UserDefaults.standard.get(key: .isTooltipDone) == nil {
                let state: ToolTipViewController.State = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0 > 0 ? .breath : .affirm
                if UIApplication.topViewController() != self {return}
                router.openToolTips(state: state)
            }
            return
        }
        router.openOnboard()
    }
    
    func deadTreeOverlayAction() {
        router.openDeadTreeDetails(model: progressTask!)
    }
}

// MARK: -
// MARK: - Table

//extension MainViewController: UITableViewDataSource {
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return 3
//    }
//
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        if indexPath.row == 0 {
//            let cell = tableView.dequeueReusableCell(ofType: MainActivityTableCell.self)
//            let task: TaskModel? = progressTask ?? DatabaseManager.shared.getLastCompletedTask()
//            cell.delegate = self
//            cell.set(model: task)
//            cell.configureTexts()
//            return cell
//        }
//
//        let cell = tableView.dequeueReusableCell(ofType: MainCollectionTableCell.self)
//        cell.set(state: indexPath.row == 1 ? .affirmations : .breath)
//        cell.delegate = self
//        cell.configure()
//        return cell
//
//    }
//}

// MARK: -
// MARK: - Delegate

//extension MainViewController: CollectionDelegate {
//    func seeAllAction(state: ContentState) {
//        router.seeAll(state: state)
//    }
//
//    func playAffirmation(model: AffirmationModel) {
//        router.openPlayAffirmation(model: model)
//    }
//
//    func openBreathing(model: BreathBaseModel) {
//        router.openBreathing(model: model)
//    }
//}

// MARK: -
// MARK: - CIRCLE BTNS ACTIONS

extension MainViewController: MainActivityDelegate {
    func treeIsDead() {
        AnalyticsManager.shared.logEvent(name: "Dead_Tree", properties: ["Shown": true])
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
//        let currentAffirmationFileName = UserDefaults.standard.get(key: .selectedAffirmationFileName) as? String
//        let afModel = Affirmations_Array.first(where: {$0.fileName.rawValue == currentAffirmationFileName})
        guard let progressTask = DatabaseManager.shared.getInProgressTask() else {return}
        
        let affDoneTasks = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        if affDoneTasks >= progressTask.affiramtionsRepeatCount {
            //все задания по афирмации готовы
            router.openAfTaskDone()
            return
        }
        
        if progressTask.checkAfTasksBlocked() {
            //перерыв между днями
            let blockMinutes = progressTask.getAfBlockTime()
            router.openAFUnavailable(time: blockMinutes)
            return
        }

        if progressTask.checkIsBreakTask(mode: .affirmation) {
            //перерыв между заданиями
            let blockMinutes = progressTask.getBreakTime(mode: .affirmation)
            router.openAFUnavailable(time: blockMinutes)
            return
        }
        
        router.seeAll(state: .affirmations, isTask: true, isOnboard: isOnboard)
//        router.openPlayAffirmation(model: afModel, isTask: true, isOnboard: isOnboard)
    } 
    
    // Breath circle btn
    func openBreathTask(isOnboard: Bool) {
        let breathDoneTasks = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        if breathDoneTasks >= progressTask?.breathRepeatCount ?? 0 {
            //все задания по дыханию готовы
            router.openBreathTaskDone()
            return
        }
        if progressTask?.checkBreathTasksBlocked() ?? false {
            //перерыв между заданиями дневной
            let blockMinutes = progressTask?.getBreathBlockTime() ?? 0
            router.openBreathUnavailable(time: blockMinutes)
            return
        }
        
        if progressTask?.checkIsBreakTask(mode: .breath) ?? false {
            //перерыв между заданиями
            let blockMinutes = progressTask?.getBreakTime(mode: .breath) ?? 1
            router.openAFUnavailable(time: blockMinutes)
            return
        }
        router.seeAll(state: .breath, isTask: true, isOnboard: isOnboard)
    }
    
    func openTasks() {
        router.openTasks()
    }
    
    func openTaskDetails(model: TaskModel) {
//        router.openTaskDetails(task: model)
        guard let t = progressTask else {return}
        router.openTaskDetails(task: t)
    }
}

// MARK: -
// MARK: - Tooltip Delegate

extension MainViewController: ToolTipDelegate {
    func affirmationTooltipAction() {
//        openAffirmationTask(isOnboard: true)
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
