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

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }

}

extension TaskViewController {
    func configure() {
        view.backgroundColor = .mainColor
        treeTaskView.set(title: "First_tree_title".localized, descr: "First_tree_descr".localized, treeImg: R.image.onboardTree3()!, seedCount: 80)
        
    }
}
