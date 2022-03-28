//
//  CollectAllViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 17.03.22.
//

import UIKit

class CollectAllViewController: UIViewController {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var crownIc: UIImageView!
    
    @IBOutlet weak var windowView: UIView!
    @IBOutlet weak var currentSeedsLbl: UILabel!
    @IBOutlet weak var allSeedsCountLbl: UILabel!
    @IBOutlet weak var windowDescrLbl: UILabel!
    
    @IBOutlet weak var btnBackView: UIView!
    @IBOutlet weak var actionBackView: UIView!
    @IBOutlet weak var moreSeedsLbl: UILabel!
    @IBOutlet weak var actionBtn: UIButton!
    
    @IBOutlet weak var btnStackVIew: UIStackView!
    @IBOutlet weak var btnLbl: UILabel!
    
    @IBOutlet weak var closeView: UIView!

    private var isFirst = true
    
    var allSeeds = 0
    private let isPremium = UserDefaults.standard.get(key: .premium) as? Bool ?? false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        actionBackView.makeGradient(colors: [UIColor("09BDD6").cgColor, UIColor("1D68D9").cgColor], isHorizontal: false)
        btnBackView.configureSmallShadow()
        
        windowView.makeGradient(colors: [
            UIColor("FFFFFF").withAlphaComponent(0.3).cgColor,
            UIColor("FFFFFF").withAlphaComponent(0.0).cgColor],
                                isHorizontal: false)
         
        isFirst = false
    }
    
    @IBAction func btnAction(_ sender: Any) {
        if isPremium {
            dismiss(animated: true)
            return
        }
        //open paywall
        dismiss(animated: true) {
            AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["More Seeds": "Show"])
            let vc = PaywallViewController()
            vc.isMoreSeeds = true
            vc.modalTransitionStyle = .crossDissolve
            vc.modalPresentationStyle = .overFullScreen
            UIApplication.topViewController()?.present(vc, animated: true, completion: nil)
        }
    }
    
    @IBAction func closeAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }

}

extension CollectAllViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        mainView.baseConfig()
        mainView.backgroundColor = UIColor("E3EDF7")
        mainView.clipsToBounds = true
        mainView.layer.cornerRadius = 18
        
        topView.makeGradient(colors: [UIColor("1D68D9").cgColor, UIColor("09BDD6").cgColor], isHorizontal: false)
        
        titleLbl.font = UIFont.systemFont(ofSize: 24, weight: .semibold)
        titleLbl.textColor = .white
        titleLbl.text = "SeedsCollected".localized
        
        descrLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        descrLbl.textColor = .white
        descrLbl.text = "YourTreesRewarded".localized(arguments: ["\(allSeeds)"])
        descrLbl.changeFont(ofText: "\(allSeeds)", with: UIFont.systemFont(ofSize: 16, weight: .bold))
        
        currentSeedsLbl.text = "\(allSeeds)"
        currentSeedsLbl.textColor = UIColor("23314B")
        
        
        allSeedsCountLbl.textColor = UIColor("0E97CD")
        
        windowDescrLbl.font = UIFont.systemFont(ofSize: 14)
        windowDescrLbl.textColor = UIColor("7987A2")
        
        windowDescrLbl.text = isPremium ? "CollectAllDescrPremium".localized : "CollectAllDescr".localized
        
        moreSeedsLbl.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        moreSeedsLbl.textColor = .white
        moreSeedsLbl.text = "MoreSeeds".localized
        
        btnBackView.baseConfig()
        
        btnLbl.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        btnLbl.textColor = .white
        btnLbl.text = "Ok".localized
        
        
        windowView.baseConfig()
        windowView.clipsToBounds = true
        windowView.backgroundColor = UIColor("E9F0F7")
        
        crownIc.isHidden = isPremium
        btnLbl.isHidden = !isPremium
        btnStackVIew.isHidden = isPremium
        closeView.isHidden = isPremium
        configureAllSeeds()
    }
    
    func configureAllSeeds() {
        let aS = Int(Double(allSeeds) * 1.5)
        if isPremium {
            allSeedsCountLbl.attributedText = nil
            allSeedsCountLbl.text = "\(aS)"
        } else {
            let attributeString: NSMutableAttributedString = NSMutableAttributedString(string: "\(aS)")
            attributeString.addAttribute(NSAttributedString.Key.strikethroughStyle, value: 1, range: NSMakeRange(0, attributeString.length))
            attributeString.addAttribute(NSAttributedString.Key.strikethroughColor, value: UIColor("23314B"), range: NSMakeRange(0, attributeString.length))

            allSeedsCountLbl.attributedText = attributeString
        }
    }
}

