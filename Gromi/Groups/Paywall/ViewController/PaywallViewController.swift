//
//  PaywallViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 16.02.22.
//

import UIKit
import StoreKit
import SwiftyStoreKit

class PaywallViewController: UIViewController {
    
    @IBOutlet weak var restoreBtn: UIButton!
    @IBOutlet weak var topView: UIView!
    
    @IBOutlet weak var topCircle: UIView!
    @IBOutlet weak var topRoundView: UIView!
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var rusTitleLbl: UILabel!

    @IBOutlet weak var priceLbl: UILabel!
    
    @IBOutlet weak var continueBtn: UIButton!
    @IBOutlet weak var continueBackView: UIView!
    @IBOutlet weak var restoreView: PaywallRestoreView!
    
    @IBOutlet weak var crownEN: UIImageView!
    
    @IBOutlet weak var closeView: UIView!
    
    @IBOutlet weak var feature1: OneFeatureView!
    @IBOutlet weak var feature2: OneFeatureView!
    @IBOutlet weak var feature3: OneFeatureView!
    @IBOutlet weak var feature4: OneFeatureView!
    @IBOutlet weak var feature5: OneFeatureView!
    @IBOutlet weak var feature6: OneFeatureView!
    
    @IBOutlet weak var reminderLbl: UILabel!
    @IBOutlet weak var reminderSwitch: UISwitch!
    @IBOutlet weak var trialLbl: UILabel!
    
    @IBOutlet weak var topDescrLbl: UILabel!
    
    
    @IBOutlet weak var circleHeight: NSLayoutConstraint!
    @IBOutlet weak var topViewHeight: NSLayoutConstraint!
    
    @IBOutlet weak var treeHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var crownTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var stackCentralConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var spiner: UIActivityIndicatorView!
    
    var isOnboard = false
    var isMoreSeeds = false
    var isWithered = false
    var isSettings = false
    
    var product: SKProduct? = IAPManager.shared.products.first(where: {$0.productIdentifier == "subsccription.week"})
    
    private var isFirst = true
    private var isProcessed = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        topView.layer.addSublayer(makeGradient(forView: topView,
                                               colors: [UIColor("09BDD6").cgColor, UIColor("1D68D9").cgColor],
                                               locations: [0.4, 0.9]))
        
        let circleGradient = makeGradient(forView: topCircle,
                                          colors: [ UIColor("09BDD6").cgColor, UIColor("1D68D9").cgColor],
                                          locations: [0.0, 0.6])
        circleGradient.cornerRadius = topCircle.frame.height / 2
        topCircle.layer.addSublayer(circleGradient)
         
        continueBackView.configureSmallShadow()
        isFirst = false
    }
    
    @IBAction func closeAction(_ sender: Any) {
        if isOnboard {
            self.view.window!.rootViewController?.dismiss(animated: true, completion: {
                NotificationCenter.default.post(name: .onboardEnded, object: nil)
            })
            return
        }
        dismiss(animated: true)
    }
     
    
    @IBAction func continueAction(_ sender: Any) {
        guard let p = product else {
            let alert = alert(title: "Oops".localized, message: "SomethingError".localized)
            alert.addAction(UIAlertAction(title: "Ok".localized, style: .cancel))
            present(alert, animated: true)
            return
        }
        if isProcessed {return}
        isProcessed = true
        spiner.startAnimating()
        if isOnboard {
            AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["Onboarding": "Press"])
        }
        if isMoreSeeds {
            AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["More Seeds": "Press"])
        }
        if isWithered {
            AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["Withered tree": "Press"])
        }
        if isSettings {
            AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["Go Premium": "Press"])
        }
        
        
        SwiftyStoreKit.purchaseProduct(p) { [weak self] result in
            guard let self = self else {return}
            self.isProcessed = false
            self.spiner.stopAnimating()
            switch result {
            case .success(let purchase):
                self.accepted()
            case .error(let error):
                let a = self.alert(title: "Ошибка", message: "Ошибка при покупке")
                a.addAction(UIAlertAction(title: "Ок", style: .default, handler: { _R in
//                    self.dismiss(animated: true, completion: nil)
                }))
                self.present(a, animated: true, completion: nil)
            }
        }
    }
    
    @IBAction func restoreAction(_ sender: Any) {
        if isProcessed {return}
        isProcessed = true
        spiner.startAnimating()
        
        var appleValidator: AppleReceiptValidator!
#if DEBUG
        appleValidator = AppleReceiptValidator(service: .sandbox, sharedSecret: "687343842f7d447999b8512ff6266f0d")
#else
        appleValidator = AppleReceiptValidator(service: .production, sharedSecret: "687343842f7d447999b8512ff6266f0d")
#endif
        SwiftyStoreKit.verifyReceipt(using: appleValidator) { [weak self] result in
            guard let self = self else {return}
            self.isProcessed = false
            self.spiner.stopAnimating()
            switch result {
            case .success(let receipt):
                let productId = "subsccription.week"
                // Verify the purchase of a Subscription
                let purchaseResult = SwiftyStoreKit.verifySubscription(
                    ofType: .autoRenewable, // or .nonRenewing (see below)
                    productId: productId,
                    inReceipt: receipt)
                    
                switch purchaseResult {
                case .purchased(let expiryDate, let items):
                    self.showRestored()
                    print("\(productId) is valid until \(expiryDate)\n\(items)\n")
                case .expired(let expiryDate, let items):
                    let alert = self.alert(title: "Oops".localized, message: "SubscriptionEnded".localized)
                    alert.addAction(UIAlertAction(title: "Ок", style: .default))
                    self.present(alert, animated: true)
                    print("\(productId) is expired since \(expiryDate)\n\(items)\n")
                case .notPurchased:
                    let a = self.alert(title: "Ошибка", message: "Ошибка при покупке")
                    a.addAction(UIAlertAction(title: "Ок", style: .default, handler: { _R in
                        self.dismiss(animated: true, completion: nil)
                    }))
                    print("The user has never purchased \(productId)")
                }

            case .error(let error):
                print("Receipt verification failed: \(error)")
            }
        }

    }
    
    @IBAction func remiderAction(_ sender: Any) {
        let isPushEnabled = UserDefaults.standard.get(key: .pushIsEnabled) as? Bool ?? false
        if isPushEnabled == true { return }
        
        guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
            return
        }
        
        if UIApplication.shared.canOpenURL(settingsUrl) {
            UIApplication.shared.open(settingsUrl, completionHandler: { (success) in
                print("Settings opened: \(success)") // Prints
            })
        }
    }
    
    func showRestored() {
        let alert = alert(title: "Success".localized, message: "SubscriptionResotred".localized)
        alert.addAction(UIAlertAction(title: "Ok".localized, style: .cancel, handler: { _ in
            self.accepted()
        }))
        present(alert, animated: true)
    }
    
    
    func accepted() {
        if isOnboard {
            AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["Onboarding": "Done"])
        }
        if isMoreSeeds {
            AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["More Seeds": "Done"])
        }
        if isWithered {
            AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["Withered tree": "Done"])
        }
        if isSettings {
            AnalyticsManager.shared.logEvent(name: "PayWall", properties: ["Go Premium": "Done"])
        }
        
        
        configureTrialReminder()
        UserDefaults.standard.save(value: true, key: .premium)
        if isOnboard {
            self.view.window!.rootViewController?.dismiss(animated: true, completion: {
                NotificationCenter.default.post(name: .onboardEnded, object: nil)
            })
            return
        }
        view.window!.rootViewController?.dismiss(animated: true, completion: {
            let top = UIApplication.topViewController()
            top?.tabBarController?.selectedIndex = 0
            top?.viewWillAppear(true)
        })
    }
    
    func configureTrialReminder() {
        if reminderSwitch.isOn == false {
            return
        }
        let remindDate = Calendar.current.date(byAdding: .hour, value: 67, to: Date())!
        let appDel = UIApplication.shared.delegate as! AppDelegate
        appDel.configureLocalNotifications(type: .trialRemider,
                                           date: remindDate,
                                           repeats: false,
                                           title: "TrialEndTitle".localized,
                                           text: "TrialEndText".localized)
    }

}

extension PaywallViewController {
    func configure() {
        configureConstraints()
        view.clipsToBounds = true
        view.backgroundColor = .mainColor
        
        
        spiner.hidesWhenStopped = true
        spiner.stopAnimating()
        
        
        restoreView.backgroundColor = .clear
        

        topRoundView.layer.cornerRadius = 270
        topRoundView.backgroundColor = .mainColor
        
        topCircle.makeRound()
        
        continueBtn.baseConfig()
        continueBtn.backgroundColor = UIColor().hex("007AFF")
        continueBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        continueBtn.setTitle("Continue".localized, for: .normal)
        continueBtn.setTitleColor(.white, for: .normal)
        
        let gradient = getGradientLayer(bounds: titleLbl.bounds)
        titleLbl.textColor = gradientColor(bounds: titleLbl.bounds, gradientLayer: gradient)
        
        let gradient2 = getGradientLayer(bounds: rusTitleLbl.bounds)
        rusTitleLbl.textColor = gradientColor(bounds: rusTitleLbl.bounds, gradientLayer: gradient2)
        
        let gradient3 = getGradientLayer(bounds: trialLbl.bounds)
        trialLbl.textColor = gradientColor(bounds: trialLbl.bounds, gradientLayer: gradient3)
        trialLbl.text = "TrialText".localized.uppercased()
        
        if let p = product {
            priceLbl.text = "PriceForWeek".localized(arguments: ["\(IAPManager.shared.getPriceFormatted(for: p) ?? "")"])
        } else {
            priceLbl.text = ""
            // показать что нет продукта
        }
        
        priceLbl.font = UIFont.systemFont(ofSize: 15, weight: .regular)
        
        restoreBtn.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        restoreBtn.setTitle("Restore".localized, for: .normal)
        restoreBtn.setTitleColor(UIColor().hex("F3F9FF"), for: .normal)
        
        let lang = UserDefaults.standard.get(key: .appLanguage) as? String
        
        titleLbl.isHidden = lang != "en"
        rusTitleLbl.isHidden = lang == "en"
        
        closeView.isHidden = true
        closeView.alpha = 0.5
        
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 4) {
            self.closeView.isHidden = false
        }
        
        feature1.set(img: UIImage(named: "Feature1")!, title: "Affirmations".localized)
        feature2.set(img: UIImage(named: "Feature2")!, title: "Breath".localized)
        feature3.set(img: UIImage(named: "Feature3")!, title: "Tasks".localized)
        feature4.set(img: UIImage(named: "Feature4")!, title: "Seeds".localized)
        feature5.set(img: UIImage(named: "Feature5")!, title: "Trees".localized)
        feature6.set(img: UIImage(named: "Feature6")!, title: "Progress".localized)
        
        reminderSwitch.backgroundColor = .mainColor
        reminderSwitch.onTintColor = UIColor("007AFF")
        let isPushEnabled = UserDefaults.standard.get(key: .pushIsEnabled) as? Bool ?? false
        reminderSwitch.isOn = isPushEnabled
        
        reminderLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        reminderLbl.textColor = UIColor("7987A2")
        reminderLbl.text = "TrialReminder".localized
        
        topDescrLbl.textColor = UIColor("23314B")
        topDescrLbl.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        topDescrLbl.text = "Enjoy".localized
    }
    
    func configureConstraints() {
        circleHeight .constant = 230//SCREEN_SIZE.height > 800 ? 263 : 200
        topViewHeight.constant = SCREEN_SIZE.height > 800 ? 250 : 155
        treeHeightConstraint.constant = SCREEN_SIZE.height > 800 ? 199 : 163
        crownTopConstraint.constant = SCREEN_SIZE.height > 800 ? 160 : 90
        stackCentralConstraint.constant = SCREEN_SIZE.height > 800 ? 0 : -30
        
    }
    
    func makeGradient(forView: UIView, colors: [CGColor], locations: [NSNumber]) -> CAGradientLayer {
        let gradient = CAGradientLayer()
        gradient.frame =  CGRect(origin: CGPoint.zero, size: forView.frame.size)
        gradient.locations = locations
        gradient.colors = colors
        return gradient
    }
    
    func gradientColor(bounds: CGRect, gradientLayer :CAGradientLayer) -> UIColor? {
        //We are creating UIImage to get gradient color.
        UIGraphicsBeginImageContext(gradientLayer.bounds.size)
        gradientLayer.render(in: UIGraphicsGetCurrentContext()!)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return UIColor(patternImage: image!)
    }
    
    func getGradientLayer(bounds : CGRect) -> CAGradientLayer{
        let gradient = CAGradientLayer()
        gradient.frame = bounds
        gradient.colors = [UIColor().hex("09BDD6").cgColor,UIColor().hex("1D68D9").cgColor]
        // start and end points
        gradient.startPoint = CGPoint(x: 0.0, y: 0.25)
        gradient.endPoint = CGPoint(x: 0, y: 1)
        return gradient
    }
}
