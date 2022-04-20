//
//  TreeOfferViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 21.02.22.
//

import UIKit
import StoreKit

protocol TreeOfferDelegate: AnyObject {
    func openByedTree()
}

class TreeOfferViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var topGradientView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var priceLbl: UILabel!
    @IBOutlet weak var getBtn: UIButton!
    @IBOutlet weak var closeView: UIView!
    
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var topLbl: UILabel!
    
    @IBOutlet weak var timeLbl: UILabel!
    
    @IBOutlet weak var spinner: UIActivityIndicatorView!
    
    
    weak var delegate: TreeOfferDelegate?
    
    var product: SKProduct? = IAPManager.shared.products.first(where: {$0.productIdentifier == "gromi.palmira"})
    private var isBuingInProgress = false

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        AnalyticsManager.shared.logEvent(name: "Limited collection", properties: ["Palmira": "Show"])
    }
    
    @IBAction func closeAction(_ sender: Any) {
        dismiss(animated: true)
    }
    
    @IBAction func getAction(_ sender: Any) {
        guard let product = product else {
            return
        }
        if isBuingInProgress {
            return
        }
        isBuingInProgress = true
        spinner.startAnimating()
        AnalyticsManager.shared.logEvent(name: "Limited collection", properties: ["Palmira": "Presss"])
    
        IAPManager.shared.buy(product: product) { [weak self] result in
            guard let self = self else {return}
            self.isBuingInProgress = false
            self.spinner.stopAnimating()
            print(result)
            do {
                if try result.get() {
                    self.accepted()
                }
            } catch {
                let a = self.alert(title: "Ошибка", message: "Ошибка при покупке")
                a.addAction(UIAlertAction(title: "Ок", style: .default, handler: { _R in
                    self.dismiss(animated: true, completion: nil)
                }))
                self.present(a, animated: true, completion: nil)
                AnalyticsManager.shared.logEvent(name: "Limited collection", properties: ["Palmira": "Error"])
            }
        }
         
    }
    
    func accepted() {
        AnalyticsManager.shared.logEvent(name: "Limited collection", properties: ["Palmira": "Done"])
        dismiss(animated: true)
        UserDefaults.standard.save(value: true, key: .isHavePalm) //вставить в после покупки
        delegate?.openByedTree() //изменить на покупку, а потом детали дерева
    }

}

extension TreeOfferViewController {
    func configure() {
        if product == nil {
            return
        }
        view.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        
        spinner.hidesWhenStopped = true
        spinner.stopAnimating()
        
        mainView.layer.cornerRadius = 18
        mainView.backgroundColor = .mainColor
        mainView.clipsToBounds = true
        
        getBtn.baseConfig()
        getBtn.backgroundColor = UIColor("007AFF")
        getBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        getBtn.setTitle("GetTree".localized, for: .normal)
        getBtn.setTitleColor(.white, for: .normal)
        
        
        topGradientView.layer.addSublayer(makeGradient(forView: topGradientView))
        
        titleLbl.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        titleLbl.textColor = .titleTextColor
        titleLbl.text = "LimitedEditionDescr".localized
        
        priceLbl.font = UIFont.systemFont(ofSize: 18)
        priceLbl.textColor = UIColor("3E4857")
        priceLbl.text = IAPManager.shared.getPriceFormatted(for: product!)
        
        topView.backgroundColor = .mainColor
        topView.layer.cornerRadius = 15
        
        topLbl.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        topLbl.text = "LimitedEdition".localized.uppercased()
        topLbl.textColor = UIColor("23314B")
        
        timeLbl.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        timeLbl.textColor = .white
        
        let minutes = UserDefaults.standard.get(key: .palmOfferMinutes) as? Int ?? 0
        let time = minutes.convertMinsToDaysHours()
        let str = "DD:hh".localized(arguments: ["\(time.days)", "\(time.hours)"])
        timeLbl.text = str   
    }
    
    func makeGradient(forView: UIView) -> CAGradientLayer {        
        let gradient: CAGradientLayer = CAGradientLayer()

        gradient.colors = [UIColor().hex("20BCED").cgColor, UIColor().hex("E778F9").cgColor]
        gradient.locations = [0.0 , 1.0]
        gradient.startPoint = CGPoint(x: 0.0, y: 1.0)
        gradient.endPoint = CGPoint(x: 0.7, y: 1.0)
        gradient.frame = CGRect(x: 0.0, y: 0.0, width: forView.frame.size.width, height: forView.frame.size.height)
        
        return gradient
    }
    
    
}
