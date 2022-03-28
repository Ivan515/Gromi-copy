//
//  NoSeedsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 23.03.22.
//

import UIKit
import Appodeal

class NoSeedsViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    
    @IBOutlet weak var topBtnView: UIView!
    @IBOutlet weak var topBtn: UIButton!
    
    @IBOutlet weak var botBtnView: UIView!
    @IBOutlet weak var botBtn: UIButton!
    
    @IBOutlet weak var afterView: UIView!
    @IBOutlet weak var plusLbl: UILabel!
    @IBOutlet weak var countLbl: UILabel!
    @IBOutlet weak var yourLbl: UILabel!
    
    @IBOutlet weak var topViewHeight: NSLayoutConstraint!
    
    private var isFirst = true
    
    private var isVideoWatched = false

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
    
    @IBAction func videoAction(_ sender: Any) {
        if Appodeal.isReadyForShow(with: .rewardedVideo) {
            AnalyticsManager.shared.logEvent(name: "Ads", properties: ["More Seeds": "Press"])
            Appodeal.showAd(.rewardedVideo, rootViewController: self)
            Appodeal.setRewardedVideoDelegate(self)
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.afterVideoConfig()
            }
            return
        }
        AnalyticsManager.shared.logEvent(name: "Ads", properties: ["More Seeds": "Error"])
        let alert = alert(title: "Wait".localized, message: "VideoDownloading".localized)
        alert.addAction(UIAlertAction(title: "Close".localized, style: .cancel, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    @IBAction func botAction(_ sender: Any) {
        if isVideoWatched {
            dismiss(animated: true, completion: nil)
            return
        }
        dismiss(animated: true) {
            UIApplication.topViewController()?.navigationController?.popViewController(animated: true)
        }
        
    }

}

extension NoSeedsViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        afterView.isHidden = true
        afterView.backgroundColor = .clear
        plusLbl.textColor = UIColor("11AF39")
        plusLbl.text = "+10"
    
        yourLbl.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        yourLbl.textColor = UIColor("23314B")
        yourLbl.text = "Your_Seeds".localized.lowercased()
    
        mainView.backgroundColor = .mainColor
        mainView.clipsToBounds = true
        mainView.layer.cornerRadius = 18
        
        topBtnView.baseConfig()
        topBtn.baseConfig()
        topBtn.backgroundColor = UIColor("007AFF")
        topBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        topBtn.setTitleColor(.white, for: .normal)
        topBtn.setTitle("WatchVideo".localized, for: .normal)
        
        botBtnView.baseConfig()
        botBtn.baseConfig()
        botBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        botBtn.setTitleColor(.mainBlue, for: .normal)
        botBtn.setTitle("ChooseAnotherTree".localized, for: .normal)
        
        titleLbl.font = UIFont.systemFont(ofSize: 24, weight: .semibold)
        titleLbl.textColor = .white
        titleLbl.text = "NoSeeds".localized
        
        descrLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        descrLbl.textColor = .white
        descrLbl.text = "WatchNget".localized(arguments: ["+10"])
        
        descrLbl.changeFont(ofText: "+10", with: UIFont.systemFont(ofSize: 16, weight: .bold))
        
        let seeds = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        countLbl.text = "\(seeds)"
    }
    
    func afterVideoConfig() {
        topViewHeight.constant = 160
        topView.layer.sublayers?.removeFirst()
        DispatchQueue.main.async {
            self.topView.makeGradient(colors: [UIColor("00C6FB").cgColor, UIColor("005BEA").cgColor], isHorizontal: true)
        }
        
        afterView.isHidden = false
        topBtnView.isHidden = true
        botBtn.setTitle("Ok".localized, for: .normal)
        view.layoutIfNeeded()
        
        titleLbl.text = "Congratulations".localized
        descrLbl.text = "SeedsReceive".localized
        
        isVideoWatched = true
    }
}

extension NoSeedsViewController: AppodealRewardedVideoDelegate {
    func rewardedVideoWillDismissAndWasFullyWatched(_ wasFullyWatched: Bool) {
        AnalyticsManager.shared.logEvent(name: "Ads", properties: ["More Seeds": "Done"])
        let seedsCount = UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
        UserDefaults.standard.save(value: seedsCount + 10, key: .seedsCount)
        
        
        if let aLabel = countLbl, countLbl.text != "\(seedsCount + 10)" {
            aLabel.pushTransition(0.4) // Invoke before changing content
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.countLbl.text = "\(seedsCount + 10)"
            }
        }
    }
    
    func rewardedVideoDidFailToPresentWithError(_ error: Error) {
        print(error)
    }
}
