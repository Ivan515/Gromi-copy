//
//  TaskDetailsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 24.02.21.
//

import UIKit

class TaskDetailsViewController: UIViewController {

    @IBOutlet weak var actionBackView: UIView!
    
    @IBOutlet weak var taskBackView: UIView!
    @IBOutlet weak var affirmBackView: UIView!
    @IBOutlet weak var breathBackView: UIView!
    
    @IBOutlet weak var taskMainView: UIView!
    @IBOutlet weak var affirmMainView: UIView!
    @IBOutlet weak var breathMainView: UIView!
    
    @IBOutlet weak var actionBtn: UIButton!
    
    
    @IBOutlet weak var treeNameLbl: UILabel!
    @IBOutlet weak var taskDaysLbl: UILabel!
    @IBOutlet weak var affirmDotView: UIView!
    @IBOutlet weak var affirmLbl: UILabel!
    @IBOutlet weak var affirmCountLbl: UILabel!
    @IBOutlet weak var affirmDescrLbl: UILabel!
    @IBOutlet weak var breathDotView: UIView!
    @IBOutlet weak var breathLbl: UILabel!
    @IBOutlet weak var breathCountLbl: UILabel!
    @IBOutlet weak var breathDescrLbl: UILabel!
    
    @IBOutlet weak var countLbl: UILabel!
    @IBOutlet weak var gifImgView: UIImageView!
    
    private var isFirst = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        
        navigationController?.setNavigationBarHidden(false, animated: false)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tabBarController?.setTabBar(hidden: true)
    }
    
    override func viewDidLayoutSubviews() {
        if isFirst == false {return}
        actionBackView.configureShadow()
        
        taskBackView.configureSmallShadow()
        affirmBackView.configureSmallShadow()
        breathBackView.configureSmallShadow()
        
        view.layoutIfNeeded()
        isFirst = false
    }
    
    func set() {
        
    }

}

extension TaskDetailsViewController {
    func configure() {
        view.backgroundColor = .mainColor
        actionBackView.baseConfig()
        actionBtn.activeConfig(title: "Growth".localized)
        
        taskBackView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        taskMainView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        
        affirmBackView.customCorners(corners: [.layerMinXMaxYCorner])
        affirmMainView.customCorners(corners: [.layerMinXMaxYCorner])
        
        breathBackView.customCorners(corners: [.layerMaxXMaxYCorner])
        breathMainView.customCorners(corners: [.layerMaxXMaxYCorner])
        
        configureLbls()
    }
    
    func configureLbls() {
        affirmLbl.text = "Affirmations".localized
        breathLbl.text = "Breath".localized
        affirmDescrLbl.text = "Times_a_day".localized.lowercased()
        breathDescrLbl.text = "Times_a_day".localized.lowercased()
        
        affirmLbl.textColor = .titleTextColor
        breathLbl.textColor = .titleTextColor
        
        affirmCountLbl.textColor = .titleTextColor
        breathCountLbl.textColor = .titleTextColor
        
        affirmDescrLbl.textColor = .textMainColor
        breathDescrLbl.textColor = .textMainColor
        
        affirmDotView.baseConfig(isRound: true)
        affirmDotView.backgroundColor = .affirmationsColor
        
        breathDotView.baseConfig(isRound: true)
        breathDotView.backgroundColor = .breathColor
        
        countLbl.text = "80"
        countLbl.textColor = .textMainColor
        
        gifImgView.makeRound()
        gifImgView.backgroundColor = .white
    }
}


extension UIButton {
    func activeConfig(title: String) {
        makeCorners()
        backgroundColor = .activeBtnColor
        setTitle(title, for: .normal)
        setTitleColor(.white, for: .normal)
        titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        layer.borderWidth = 1
        layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
    }
}
