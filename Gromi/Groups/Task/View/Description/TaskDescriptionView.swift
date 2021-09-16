//
//  TaskDescriptionView.swift
//  Gromi
//
//  Created by Ivan Apet on 19.03.21.
//

import UIKit

class TaskDescriptionView: BaseNibView {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var affirmTitleLbl: UILabel!
    @IBOutlet weak var breathTitleLbl: UILabel!
    @IBOutlet weak var affirmCountLbl: UILabel!
    @IBOutlet weak var breathCountLbl: UILabel!
    @IBOutlet weak var affirmTimesTextLbl: UILabel!
    @IBOutlet weak var breathTimesTextLbl: UILabel!
    @IBOutlet weak var actionView: UIView!
    @IBOutlet weak var actionBtn: UIButton!
    
    @IBOutlet weak var btnTopConstraint: NSLayoutConstraint!

    private var isFirst = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        actionView.configureSmallShadow()
        isFirst = false
    }
    
    @IBAction func growAction(_ sender: Any) {
        window!.rootViewController?.dismiss(animated: true, completion: {
//            NotificationCenter.default.post(name: .progressChanged, object: nil)
            NotificationCenter.default.post(name: .onboardEnded, object: nil)
            AnalyticsManager.shared.logEvent(name: "Onboarding", properties: ["finished":"1"])
        })
        
    }
    
    func set(model: TaskModel) { // needModel
        titleLbl.text = model.treeModel!.name.localized
        descrLbl.text = "\(model.minimalDaysCount) \("Day".localized.lowercased())"
        affirmCountLbl.text = "\(model.affiramtionsRepeatCount)"
        breathCountLbl.text = "\(model.breathRepeatCount )"
        
        affirmTimesTextLbl.text = model.affiramtionsRepeatCount > 1 ? "Times_a_day".localized.lowercased() : "Time_a_day".localized.lowercased()
        breathTimesTextLbl.text = model.breathRepeatCount > 1 ? "Times_a_day".localized.lowercased() : "Time_a_day".localized.lowercased()
    }
}

extension TaskDescriptionView {
    func configure() {
        backgroundColor = .mainColor
        affirmTitleLbl.text = "Affirmations".localized
        breathTitleLbl.text = "Breath".localized
        
        titleLbl.configure(config: .viewControllerTitle)
        descrLbl.configure(config: .descr)
        
        actionView.baseConfig()
        actionBtn.baseConfig()
        actionBtn.setTitleColor(.titleTextColor, for: .normal)
        actionBtn.setTitleColor(UIColor.textMainColor.withAlphaComponent(0.7), for: .disabled)
        
        actionBtn.isEnabled = true
        
        actionBtn.setTitle("Grow_the_tree".localized, for: .normal)
        
        btnTopConstraint.constant = SCREEN_SIZE.height > 800 ? 40 : 20
    }
}
