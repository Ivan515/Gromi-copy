//
//  TaskViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 19.03.21.
//

import UIKit

class TaskViewController: UIViewController {
    
    @IBOutlet weak var treeTaskView: TaskTreeView!
    @IBOutlet weak var taskDecriptionView: TaskDescriptionView!
    
    @IBOutlet weak var botViewHeightConstraint: NSLayoutConstraint! //314

    var task: TaskModel!
    var isOnboard = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if isOnboard {
            AnalyticsManager.shared.logEvent(name: "Trees", properties: ["\(task.treeModel?.name ?? "")": "Started"])
            UserDefaults.standard.save(value: true, key: .isNewOnboard)
            UserDefaults.standard.save(value: true, key: .isOnboardingDone)
            UserDefaults.standard.save(value: task.availableAffirmationsPerDay, key: .availableAffirmationsTaskCount)
            UserDefaults.standard.save(value: task.availableBreathPerDay, key: .availableBreathTaskCount)
        }
    }

}

extension TaskViewController {
    func configure() {
        view.backgroundColor = .mainColor
        
        botViewHeightConstraint.constant = SCREEN_SIZE.height > 800 ? 314 : 260
        
        treeTaskView.set(title: "First_tree_title".localized, descr: "First_tree_descr".localized)
        set(model: task)
        DatabaseManager.shared.saveInpProgress(task: task)
    }
    
    func set(model: TaskModel) {
        treeTaskView.configureWith(model: model)
        taskDecriptionView.set(model: model)
    }
}
