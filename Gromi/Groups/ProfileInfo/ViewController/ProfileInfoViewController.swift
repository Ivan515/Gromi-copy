//
//  ProfileInfoViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 3.03.21.
//

import UIKit

class ProfileInfoViewController: UIViewController {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var nameView: ViewWithTextField!
    @IBOutlet weak var emailView: ViewWithTextField!
    @IBOutlet weak var actionView: UIView!
    @IBOutlet weak var actionBtn: UIButton!

    private var isFirst = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        actionView.configureSmallShadow()
        isFirst = false
    }

}

extension ProfileInfoViewController {
    func configure() {
        view.backgroundColor = .mainColor
        
        titleLbl.configure(config: .viewControllerTitle)
        titleLbl.text = "Profile_info".localized
        
        descrLbl.configure(config: .descr)
        descrLbl.text = "Update_profile".localized
                
        nameView.setPlaceholder("Name".localized)
        emailView.setPlaceholder("Email")
        
        actionView.baseConfig()
        actionBtn.baseConfig()
        actionBtn.setTitleColor(.titleTextColor, for: .normal)
        actionBtn.setTitleColor(UIColor.textMainColor.withAlphaComponent(0.7), for: .disabled)
        
        actionBtn.isEnabled = true
        
        actionBtn.setTitle("Update".localized, for: .normal)
        
    }
}
