//
//  NoSeedsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 23.03.22.
//

import UIKit

class NoSeedsViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    
    @IBOutlet weak var topBtnView: UIView!
    @IBOutlet weak var topBtn: UIButton!
    
    @IBOutlet weak var botBtnView: UIView!
    @IBOutlet weak var botBtn: UIButton!
    
    private var isFirst = true

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        topView.makeGradient(colors: [UIColor("00C6FB").cgColor, UIColor("005BEA").cgColor], isHorizontal: true)
        DispatchQueue.main.async {
            self.topBtnView.configureSmallShadow()
            self.botBtnView.configureShadow()
        }
        
        isFirst = false
    }
    
    @IBAction func botAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }

}

extension NoSeedsViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        mainView.backgroundColor = .mainColor
        mainView.clipsToBounds = true
        mainView.layer.cornerRadius = 18
        
        topBtnView.baseConfig()
        topBtn.baseConfig()
        topBtn.backgroundColor = UIColor("007AFF")
        topBtn.setTitleColor(.white, for: .normal)
        topBtn.setTitle("SeeVideo".localized, for: .normal)
        
        botBtnView.baseConfig()
        botBtn.baseConfig()
        botBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        botBtn.setTitleColor(.mainBlue, for: .normal)
        botBtn.setTitle("ChooseAnother".localized, for: .normal)
        
        titleLbl.font = UIFont.systemFont(ofSize: 24, weight: .semibold)
        titleLbl.textColor = .white
        titleLbl.text = "NoSeeds".localized
        
        descrLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        descrLbl.textColor = .white
        descrLbl.text = "WatcNget".localized
    }
}
