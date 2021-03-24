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
    func openOnboard() {
        let vc = OnboardingViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        present(vc: vc, animated: false)
    }
    
    func openToolTips() {
        let vc = ToolTipViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc: vc)
    }
    
    func openCongratulations() {
        let vc = CongratulationsViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc: vc)
    }
    
    func openPermissions() {
        let vc = NotificationsPermissionViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc: vc)
    }
    
    func openTasks() {
        let vc = ChangeAffirmationViewController.loadFromNib()
        vc.modalPresentationStyle = .overFullScreen
        present(vc: vc)
    }
    
    func openTaskDetails() {
        let vc = TaskViewController.loadFromNib()
        present(vc: vc)
    }
    
    func seeAll(state: ContentState) {
        let vc = state == .affirmations ? AllAffirmationsViewController() : AllBreathViewController()
        push(vc: vc)
    }
    
    func openPlayAffirmation(model: AffirmationModel) {
        let vc = AffirmationPlayerViewController.loadFromNib()
        vc.set(model: model)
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

