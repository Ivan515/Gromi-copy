//
//  ProfileOverlayViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 31.08.21.
//

import UIKit

protocol ProfileOverlayDelegate: AnyObject {
    func openTask()
}

class ProfileOverlayViewController: UIViewController {
    
    @IBOutlet weak var topImgView: UIImageView!
    @IBOutlet weak var treeNameLbl: UILabel!
    @IBOutlet weak var viewText: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var dotView: UIView!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    
    weak var delegate: ProfileOverlayDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    @IBAction func btnAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
        delegate?.openTask()
    }
}

extension ProfileOverlayViewController {
    func configure() {
        view.backgroundColor = .black.withAlphaComponent(0.4)
        
        treeNameLbl.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        treeNameLbl.textColor = .white
        treeNameLbl.text = "Pushista".localized
        
        viewText.layer.cornerRadius = 14
        viewText.backgroundColor = .mainColor
        
        dotView.baseConfig(isRound: true)
        dotView.backgroundColor = UIColor().hex("34C759")
        
        titleLbl.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        titleLbl.textColor = UIColor().hex("23314B")
        titleLbl.text = "Tap".localized
        
        descrLbl.font = UIFont.systemFont(ofSize: 13)
        descrLbl.textColor = UIColor().hex("23314B")
        descrLbl.text = "Tap_description".localized
        
        topConstraint.constant = SCREEN_SIZE.height > 800 ? 166 : 190
    }
}
