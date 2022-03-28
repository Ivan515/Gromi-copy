//
//  MainVcRouter.swift
//  Gromi
//
//  Created by Ivan Apet on 24.03.21.
//

import UIKit

class MainVcRouter: NSObject {
    
    private let viewController: MainViewController!
    
    init(vc: MainViewController) {
        viewController = vc
        super.init()
    }
}

// MARK: -
// MARK: - Routes

extension MainVcRouter {
    func openTrackDetails(state: TrackDetailView.State) {
        let vc = TrackDetailsViewController.loadFromNib()
        vc.state = state
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overFullScreen
        present(vc: vc)
    }
    
    func openUpdate() {
        let vc = HardUpdateViewController.loadFromNib()
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overFullScreen
        present(vc: vc, animated: true)
    }
    
    func openOnboard() {
        let vc = OnboardingViewController.loadFromNib()
        let navig = UINavigationController(rootViewController: vc)
        navig.modalPresentationStyle = .overFullScreen
        present(vc: navig, animated: false)
    }
    
    func openToolTips(state: ToolTipState) {
        var vc: UIViewController!
        if UserDefaults.standard.get(key: .isFreeUser) as? Bool ?? false {
            vc = NewToolTipViewController.loadFromNib()
            (vc as! NewToolTipViewController).delegate = viewController
            (vc as! NewToolTipViewController).toolTipState = state
            if state == .breath {
                (vc as! NewToolTipViewController).state = .treeEnd
            }
        } else {
            vc = ToolTipViewController.loadFromNib()
            (vc as! ToolTipViewController).state = state
            (vc as! ToolTipViewController).delegate = viewController
        }
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc: vc)
    }
    
    func openCongratulations(model: TaskModel, isOnboard: Bool) {
        let vc = CongratulationsViewController.loadFromNib()
        vc.set(model: model)
        vc.isOnboard = UserDefaults.standard.get(key: .firstCongratulations) as? Bool ?? true
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        viewController.present(vc, animated: true) {
            self.viewController.enableTabbarItems()
        }
    }
    
    func openPushPermissions() {
        UserDefaults.standard.save(value: true, key: .pushPermissionShowed)
        let appDel = UIApplication.shared.delegate as! AppDelegate 
        appDel.requestAuthForLocalNotifications { isOn in
            UserDefaults.standard.save(value: isOn, key: .pushIsEnabled)
            UserDefaults.standard.save(value: isOn, key: .seedsReminderPushIsOn)
            UserDefaults.standard.save(value: isOn, key: .treeReminderPushIsOn)
            DispatchQueue.main.async {
                self.openToolTips(state: .affirm)
            }
        }
        
    }
    
    func openTasks() {
        let vc = AllAffirmationsViewController()
        vc.isChangingTask = true
        vc.modalPresentationStyle = .overFullScreen
        push(vc: vc)
    }
    
    func openTaskDetails(task: TaskModel) {
        if task.isTreeDead() {
            if let prem = UserDefaults.standard.get(key: .premium) as? Bool, prem {
                return
            }
            openDeadTreeDetails(model: task)
            return
        }
        let vc = SmallTaskDetailsViewController.loadFromNib()
        vc.set(model: task)
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc: vc)
    }
    
    func seeAll(state: ContentState, isTask: Bool = false, isOnboard: Bool = false) {
        let vc = state == .affirmations ? AllAffirmationsViewController() : AllBreathViewController()
        if vc is AllBreathViewController {
            (vc as! AllBreathViewController).isTask = isTask
            (vc as! AllBreathViewController).isOnboard = isOnboard
            (vc as! AllBreathViewController).breathPlayerDelegate = viewController
        } else if vc is AllAffirmationsViewController {
            (vc as! AllAffirmationsViewController).isTask = isTask
            (vc as! AllAffirmationsViewController).isOnboard = isOnboard
            (vc as! AllAffirmationsViewController).delegate = viewController
        }
        push(vc: vc)
    }
    
    func openPlayAffirmation(model: AffirmationModel, isTask: Bool = false, isOnboard: Bool = false) {
        let vc = AffirmationPlayerViewController.loadFromNib()
        vc.set(model: model)
        vc.isTask = isTask
        vc.delegate = viewController
        vc.isOnboard = isOnboard
        let navig = UINavigationController(rootViewController: vc)
        navig.modalPresentationStyle = .overFullScreen
        navig.modalTransitionStyle = .coverVertical
        present(vc: navig)
    }
    
    func openBreathing(model: BreathBaseModel) {
        let vc = BreathViewController.loadFromNib()
        vc.model = model
        vc.modalPresentationStyle = .overFullScreen
        present(vc: vc)
    }
    
    func openAFUnavailable(time: Int) {
        let convertedTime = time.convertMinsTo()
        var text = ""
        if convertedTime.hours == 0, convertedTime.minutes > 0 {
            text = "Af_unavailable_text".localized(arguments: ["\(convertedTime.minutes)", "\("Min".localized)"])
        } else {
            text = "Af_unavailable_text".localized(arguments: ["\(convertedTime.hours)", "\(makeHoursString(value: convertedTime.hours))"])
        }
        let alert = viewController.alert(title: "Af_unavailable".localized,
                                         message: text)
        alert.addAction(UIAlertAction(title: "Ok".localized, style: .default, handler: nil))
        viewController.present(alert, animated: true, completion: nil)
    }
    
    func openBreathUnavailable(time: Int) {
        let convertedTime = time.convertMinsTo()
        var text = ""
        if convertedTime.hours == 0, convertedTime.minutes > 0 {
            text = "Af_unavailable_text".localized(arguments: ["\(convertedTime.minutes)", "\("Min".localized)"])
        } else {
            text = "Af_unavailable_text".localized(arguments: ["\(convertedTime.hours)", "\(makeHoursString(value: convertedTime.hours))"])
        }
        let alert = viewController.alert(title: "Af_unavailable".localized,
                                         message: text)
        alert.addAction(UIAlertAction(title: "Ok".localized, style: .default, handler: nil))
        viewController.present(alert, animated: true, completion: nil)
    }
    
    func makeHoursString(value: Int) -> String {
        var res = "Hour"
        if UserDefaults.standard.get(key: .appLanguage) as? String == "en" {
            return value == 1 ? res.lowercased() : "hours"
        }
        
        res = "часов"
        if (value >= 2 && value <= 4) || value > 21 {
            return "часа"
        }
        
        if value == 21 {
            res = "час"
        }
        
        return res
    }
    
    func openAfTaskDone() {
        let a = viewController.alert(title: "Task_af_done_title".localized, message: "Task_af_done_text".localized)
        a.addAction(UIAlertAction(title: "Ok".localized, style: .default, handler: nil))
        present(vc: a)
    }
    
    func openBreathTaskDone() {
        let a = viewController.alert(title: "Task_breath_done_title".localized, message: "Task_breath_done_text".localized)
        a.addAction(UIAlertAction(title: "Ok".localized, style: .default, handler: nil))
        present(vc: a)
    }
    
    func openTreeDeadOverlay() {
        let vc = DeadTreeOverlayViewController.loadFromNib()
        vc.modalTransitionStyle = .crossDissolve
        vc.modalPresentationStyle = .overFullScreen
        present(vc: vc)
    }
    
    func openDeadTreeDetails(model: TaskModel) {
        AnalyticsManager.shared.logEvent(name: "Dead_Tree", properties: ["Start_Again": true]) // Analytycs#
        let vc = DeadTreeAdViewController()
        vc.model = model
        vc.delegate = viewController
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc: vc)
    }
    
    func openPaywall() {
        AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["Withered tree": "Show"])
        let vc = PaywallViewController()
        vc.isWithered = true
        vc.modalPresentationStyle = .fullScreen
        vc.modalTransitionStyle = .crossDissolve
        UserDefaults.standard.save(value: true, key: .paywallAutoShow)
        present(vc: vc)
    }
    
    func openCongratAfterAlive(t: TaskModel) {
        let vc = TreeAliveViewController()
        vc.model = t
        vc.modalPresentationStyle = .overCurrentContext
        vc.modalTransitionStyle = .crossDissolve
        viewController.tabBarController?.present(vc, animated: true, completion: nil)
//        present(vc: vc)
    }
}

// MARK: -
// MARK: - Core

private extension MainVcRouter {
    func present(vc: UIViewController, animated: Bool = true) {
        viewController.present(vc, animated: animated, completion: nil)
    }
    
    func push(vc: UIViewController) {
        viewController.navigationController?.pushViewController(vc, animated: true)
    }
}
