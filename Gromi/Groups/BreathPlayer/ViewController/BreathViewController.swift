//
//  BreathViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 9.03.21.
//

import UIKit

class BreathViewController: UIViewController {
    
    @IBOutlet weak var animationView: BreathAnimationView!
    @IBOutlet weak var infoView: BreathInfoView!
    @IBOutlet weak var setCountView: BreathSetView!
    
    @IBOutlet weak var timeLbl: UILabel!
    @IBOutlet weak var durationLbl: UILabel!

    var model = BreathBalanceModel
    private var currentSets = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    @IBAction func closeAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
}

extension BreathViewController {
    func configure() {
        timeLbl.text = "Time".localized
        view.backgroundColor = .mainColor
        animationView.set(startWidth: 68)
        
        infoView.set(model: model)
        infoView.delegate = self
        durationLbl.text = model.makeDurationString(setCount: currentSets)
        setCountView.delegate = self
    }
}

extension BreathViewController: ChangeBreathModelDelegate {
    func changedBreath(model: BreathBaseModel) {
        self.model = model
        durationLbl.text = model.makeDurationString(setCount: currentSets)
    }
}

extension BreathViewController: BreathSetDelegate {
    func setCountChanged(newCount: Int) {
        currentSets = newCount
        durationLbl.text = model.makeDurationString(setCount: currentSets)
    }
}
