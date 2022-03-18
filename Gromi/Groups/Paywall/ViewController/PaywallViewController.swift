//
//  PaywallViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 16.02.22.
//

import UIKit
import StoreKit

class PaywallViewController: UIViewController {
    
    @IBOutlet weak var restoreBtn: UIButton!
    @IBOutlet weak var topView: UIView!
    
    @IBOutlet weak var topCircle: UIView!
    @IBOutlet weak var topRoundView: UIView!
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var rusTitleLbl: UILabel!
    
    @IBOutlet weak var adLbl1: UILabel!
    @IBOutlet weak var adLbl2: UILabel!
    @IBOutlet weak var adLbl3: UILabel!
    
    @IBOutlet weak var priceLbl: UILabel!
    
    @IBOutlet weak var continueBtn: UIButton!
    @IBOutlet weak var continueBackView: UIView!
    @IBOutlet weak var restoreView: PaywallRestoreView!
    
    @IBOutlet weak var crownEN: UIImageView!
    @IBOutlet weak var crownRU: UIImageView!
    
    @IBOutlet weak var circleHeight: NSLayoutConstraint!
    @IBOutlet weak var treeHeight: NSLayoutConstraint!
    @IBOutlet weak var topViewHeight: NSLayoutConstraint!
    @IBOutlet weak var startTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var startBotConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnTopConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var spiner: UIActivityIndicatorView!
    
    var isOnboard = false
    
    var product: SKProduct? = IAPManager.shared.products.first(where: {$0.productIdentifier == "subsccription.week"})
    
    private var isFirst = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        topView.layer.addSublayer(makeGradient(forView: topView))
        
        let circleGradient = makeGradient(forView: topCircle)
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
        guard let p = product else { return }
        spiner.startAnimating()
        accepted()
//        IAPManager.shared.buy(product: p) { result in
//            self.spiner.stopAnimating()
//            print(result)
//            do {
//                if try result.get() {
//                    self.accepted()
//                }
//            } catch {
//                let a = self.alert(title: "Ошибка", message: "Ошибка при покупке")
//                a.addAction(UIAlertAction(title: "Ок", style: .default, handler: { _R in
//                    self.dismiss(animated: true, completion: nil)
//                }))
//                self.present(a, animated: true, completion: nil)
//            }
//        }
    }
    
    func accepted() {
        UserDefaults.standard.save(value: true, key: .premium)
        view.window!.rootViewController?.dismiss(animated: true, completion: {
            let top = UIApplication.topViewController()
            top?.tabBarController?.selectedIndex = 0
        })
    }

}

extension PaywallViewController {
    func configure() {
        configureConstraints()
        view.clipsToBounds = true
        
        spiner.hidesWhenStopped = true
        spiner.stopAnimating()
        
        view.backgroundColor = UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1)
        restoreView.backgroundColor = .clear
        
//        topRoundView.layer.cornerRadius = 120
        topRoundView.layer.cornerRadius = 270
        topRoundView.backgroundColor = UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1)
        
        topCircle.makeRound()
        
        continueBtn.baseConfig()
        continueBtn.backgroundColor = UIColor().hex("007AFF")
        continueBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        continueBtn.setTitle("Continue".localized, for: .normal)
        continueBtn.setTitleColor(.white, for: .normal)
        
//        titleLbl.text = "Go Premium"
//
//        rusTitleLbl.text = "Премиум"
        
        let gradient = getGradientLayer(bounds: titleLbl.bounds)
        titleLbl.textColor = gradientColor(bounds: titleLbl.bounds, gradientLayer: gradient)
        
        let gradient2 = getGradientLayer(bounds: rusTitleLbl.bounds)
        rusTitleLbl.textColor = gradientColor(bounds: rusTitleLbl.bounds, gradientLayer: gradient2)
        
        adLbl1.text = "Feature1".localized
        adLbl2.text = "Feature2".localized
        adLbl3.text = "Feature3".localized
        
        priceLbl.text = "PriceForWeek".localized(arguments: ["\(IAPManager.shared.getPriceFormatted(for: product!) ?? "")"])
        priceLbl.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        
        restoreBtn.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        restoreBtn.setTitle("Restore".localized, for: .normal)
        restoreBtn.setTitleColor(UIColor().hex("F3F9FF"), for: .normal)
        
        let lang = UserDefaults.standard.get(key: .appLanguage) as? String
        
        titleLbl.isHidden = lang != "en"
        rusTitleLbl.isHidden = lang == "en"
        
        crownEN.isHidden = lang != "en"
        crownRU.isHidden = lang == "en"
    }
    
    func configureConstraints() {
        circleHeight .constant = SCREEN_SIZE.height > 800 ? 263 : 200
        treeHeight.constant = SCREEN_SIZE.height > 800 ? 455 : 350
        topViewHeight.constant = SCREEN_SIZE.height > 800 ? 350 : 255
        startTopConstraint.constant = SCREEN_SIZE.height > 800 ? 30 : 15
        startBotConstraint.constant = SCREEN_SIZE.height > 800 ? 25 : 13
        btnTopConstraint.constant = SCREEN_SIZE.height > 800 ? 20 : 10
    }
    
    func makeGradient(forView: UIView) -> CAGradientLayer {
        let gradient = CAGradientLayer()
        gradient.frame =  CGRect(origin: CGPoint.zero, size: forView.frame.size)
        gradient.colors =  [UIColor().hex("09BDD6").cgColor, UIColor().hex("1D68D9").cgColor]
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

//    let textView = UITextView(frame: CGRect(x: 0, y: 0, width: 400, height: 400))
//    textView.font = UIFont.boldSystemFont(ofSize:50)
//    textView.textAlignment = .center
//    textView.text = "Hello World!"
//    let gradient = getGradientLayer(bounds: textView.bounds)
//    textView.textColor = gradientColor(bounds: textView.bounds, gradientLayer: gradient)
}
