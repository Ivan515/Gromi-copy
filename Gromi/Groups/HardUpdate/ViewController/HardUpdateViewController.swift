//
//  HardUpdateViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 16.12.21.
//

import UIKit

class HardUpdateViewController: UIViewController {
    
    @IBOutlet weak var topLbl: UILabel!
    @IBOutlet weak var secLbl: UILabel!
    @IBOutlet weak var versionLbl: UILabel!
    @IBOutlet weak var botLbl: UILabel!
    @IBOutlet weak var actionBtn: UIButton!
    @IBOutlet weak var botView: UIView!
    
    private var isFirst = true

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst {
            botView.configureSmallShadow()
            isFirst = false
        }
    }
    
    @IBAction func openAction(_ sender: Any) {
        if let url = URL(string: "itms-apps://apple.com/app/id1561743713") {
            UIApplication.shared.open(url)
        }
    }
}


extension HardUpdateViewController {
    func configure() {
        view.backgroundColor = .mainColor
        
        topLbl.configure(config: .small)
        topLbl.text = "HardUpdateSorry".localized
        
        secLbl.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        secLbl.textColor = UIColor().hex("23314B")
        secLbl.text = "UnavailableVersion".localized
        
        versionLbl.configure(config: .small)
        let v = "Version".localized(arguments: [GET_VERSION(), "\(RemoteConfigManager.shared.getLastVersionString())"])
        versionLbl.text = v
        
        
        botLbl.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        botLbl.textColor = UIColor().hex("23314B")
        botLbl.text = "GoToUpdate".localized
        
        
        botView.baseConfig()
        
        actionBtn.baseConfig()
        actionBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        actionBtn.setTitle("GoAppStore".localized, for: .normal)
    }
    
}
