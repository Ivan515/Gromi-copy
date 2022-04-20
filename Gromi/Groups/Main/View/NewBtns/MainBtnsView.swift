//
//  MainBtnsView.swift
//  Gromi
//
//  Created by Ivan Apet on 28.01.22.
//

import UIKit

protocol MainActivityDelegate: AnyObject {
    func openTasks()
    func openTaskDetails(model: TaskModel)
    func openAffirmationTask(isOnboard: Bool)
    func openBreathTask(isOnboard: Bool)
    func showResetAlert()
    func treeIsDead()
}


class MainBtnsView: BaseNibView {
    
    @IBOutlet weak var afLbl: UILabel!
    @IBOutlet weak var brLbl: UILabel!
    @IBOutlet weak var taskCountLbl: UILabel!
    @IBOutlet weak var afBtn: UIButton!
    @IBOutlet weak var brBtn: UIButton!
    
    weak var delegate: MainActivityDelegate?

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    @IBAction func afAction(_ sender: Any) {
        delegate?.openAffirmationTask(isOnboard: false)
    }
    
    @IBAction func brAction(_ sender: Any) {
        delegate?.openBreathTask(isOnboard: false)
    }
    
    func set(count: Int) {
        taskCountLbl.isHidden = false
        UIView.animate(withDuration: 0.2, animations: { () -> Void in
            self.taskCountLbl.transform = .init(scaleX: 1.5, y: 1.5)
        }) { (finished: Bool) -> Void in
            self.taskCountLbl.text = count == 0 ? "" : "\(count)"
            UIView.animate(withDuration: 0.25, animations: { () -> Void in
                self.taskCountLbl.transform = .identity
            })
        }
    }
    
    func hideCount() {
        taskCountLbl.isHidden = true
        taskCountLbl.text = ""
    }
    
    func updateText() {
        afLbl.text = "Affirmations".localized
        brLbl.text = "Breath".localized
    }
}

extension MainBtnsView {
    func configure() {
        let color = UIColor().hex("7A8AA4")
        brLbl.textColor = color
        afLbl.textColor = color
        
        afLbl.text = "Affirmations".localized
        brLbl.text = "Breath".localized
        
        afBtn.setTitle("", for: .normal)
        brBtn.setTitle("", for: .normal)
        
        taskCountLbl.text = ""
    }
}
