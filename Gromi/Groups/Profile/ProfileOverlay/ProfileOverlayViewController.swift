//
//  ProfileOverlayViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 31.08.21.
//

import UIKit

protocol ProfileOverlayDelegate: AnyObject {
    func openTask()
    func seedCollection()
}



class ProfileOverlayViewController: UIViewController {
    
    enum Mode {
        case newTree
        case seeds
    }
    
    @IBOutlet weak var topImgView: UIImageView!
    @IBOutlet weak var viewText: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var topArrow: UIImageView!
    @IBOutlet weak var dotView: UIView!
    
    @IBOutlet weak var seedView: UIView!
    @IBOutlet weak var seedArrowImg: UIImageView!
    @IBOutlet weak var seedTitle: UILabel!
    @IBOutlet weak var seedDot: UIView!
    @IBOutlet weak var seedDescr: UILabel!
    @IBOutlet weak var seedImgView: UIImageView!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    
    weak var delegate: ProfileOverlayDelegate?
    private var mode: Mode!

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        switch mode {
        case .newTree:
            UIView.animate(withDuration: 0.3) {
                self.viewText.alpha = 1
                self.topImgView.alpha = 1
                self.topArrow.alpha = 1
            }
        case .seeds:
            UIView.animate(withDuration: 0.3) {
                self.seedView.alpha = 1
                self.seedArrowImg.alpha = 1
                self.seedImgView.alpha = 1
            }
        default: break
        }
    }
    
    
    @IBAction func btnAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
        delegate?.openTask()
    }
    
    func setMode(mode: Mode) {
        self.mode = mode
    }
}

extension ProfileOverlayViewController {
    func configure() {
        view.backgroundColor = .black.withAlphaComponent(0.4)
        
        configureNewTreeTip()
        configureSeedTip()
    }
    
    func configureNewTreeTip() {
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
        
        self.viewText.alpha = 0
        self.topImgView.alpha = 0
        self.topArrow.alpha = 0
        
        topConstraint.constant = SCREEN_SIZE.height > 800 ? 166 : 190
    }
    
    func configureSeedTip() {
        seedView.layer.cornerRadius = 14
        seedView.backgroundColor = .mainColor
        
        seedTitle.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        seedTitle.textColor = UIColor().hex("23314B")
        seedTitle.text = "Tap".localized
        
        seedDescr.font = UIFont.systemFont(ofSize: 13)
        seedDescr.textColor = UIColor().hex("23314B")
        seedDescr.text = "Tap_seeds".localized
        
        seedDot.baseConfig(isRound: true)
        seedDot.backgroundColor = UIColor().hex("34C759")
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(seedTap))
        seedImgView.addGestureRecognizer(tap)
        seedImgView.isUserInteractionEnabled = true
        
        self.seedView.alpha = 0
        self.seedArrowImg.alpha = 0
        self.seedImgView.alpha = 0
    }
    
    @objc func seedTap() {
        showTopTip()
    }
    
    func showTopTip() {
        UIView.animate(withDuration: 0.3) {
            self.seedView.alpha = 0
            self.seedArrowImg.alpha = 0
            self.seedImgView.alpha = 0
        } completion: { e in
            self.delegate?.seedCollection()
            self.dismiss(animated: true, completion: nil)
        }

    }
}

