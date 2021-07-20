//
//  NotificationsPermissionViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 23.03.21.
//

import UIKit

class NotificationsPermissionViewController: UIViewController {

    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    
    @IBOutlet weak var treeBackView: UIView!
    @IBOutlet weak var seedsBackView: UIView!
    
    @IBOutlet weak var treeView: NotificationInfoView!
    @IBOutlet weak var seedsView: NotificationInfoView!
    
    private var isFirst = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        UserDefaults.standard.save(value: true, key: .pushPermissionShowed)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        view.layoutIfNeeded()
        treeBackView.configureShadow()
        seedsBackView.configureShadow()
        isFirst = false
    }
    
    @IBAction func closeAction(_ sender: Any) {
        dismiss(animated: true) {
            let vc = UIApplication.topViewController() as? MainViewController
            vc?.router.openToolTips(state: .affirm)
        }
    }
}

extension NotificationsPermissionViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
    
        mainView.makeCorners(radius: 18)
        mainView.backgroundColor = .mainColor
        mainView.layer.borderWidth = 1
        mainView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        mainView.makeShadow(shadowColor: UIColor().hex("3E4857").withAlphaComponent(0.21))
        
        titleLbl.configure(config: .viewControllerTitle)
        descrLbl.configure(config: .descr)
        
        titleLbl.text = "Notifications".localized
        descrLbl.text = "Notif_descr".localized
        
        treeView.set(mode: .treeReminders)
        seedsView.set(mode: .seedsCollection)
        
        treeBackView.baseConfig()
        seedsBackView.baseConfig()
        
        
    }
}
