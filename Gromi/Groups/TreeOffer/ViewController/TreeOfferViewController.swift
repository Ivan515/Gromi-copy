//
//  TreeOfferViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 21.02.22.
//

import UIKit

class TreeOfferViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var topGradientView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var priceLbl: UILabel!
    @IBOutlet weak var getBtn: UIButton!
    @IBOutlet weak var closeView: UIView!
    
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var topLbl: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    @IBAction func closeAction(_ sender: Any) {
        dismiss(animated: true)
    }
    
    @IBAction func getAction(_ sender: Any) {
        
    }

}

extension TreeOfferViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        
        mainView.makeCorners()
        mainView.backgroundColor = .mainColor
        mainView.clipsToBounds = true
        
        getBtn.baseConfig()
        getBtn.backgroundColor = UIColor("007AFF")
        getBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        getBtn.setTitle("Получить", for: .normal)
        getBtn.setTitleColor(.white, for: .normal)
        
        topGradientView.layer.addSublayer(makeGradient(forView: topGradientView))
        
        titleLbl.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        titleLbl.textColor = .titleTextColor
        titleLbl.text = "Получи дерево из лимитированной коллекции"
        
        priceLbl.font = UIFont.systemFont(ofSize: 18)
        priceLbl.textColor = UIColor("3E4857")
        priceLbl.text = "$2.99"
        
        topView.backgroundColor = .mainColor
        topView.layer.cornerRadius = 15
        
        topLbl.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        topLbl.text = "РЕДКАЯ НАХОДКА"
        topLbl.textColor = UIColor("23314B")
    }
    
    func makeGradient(forView: UIView) -> CAGradientLayer {
//        let gradient = CAGradientLayer()
//        gradient.frame =  CGRect(origin: CGPoint.zero, size: forView.frame.size)
//        gradient.colors =  [UIColor().hex("20BCED").cgColor, UIColor().hex("E778F9").cgColor]
        
        let gradient: CAGradientLayer = CAGradientLayer()

        gradient.colors = [UIColor().hex("20BCED").cgColor, UIColor().hex("E778F9").cgColor]
        gradient.locations = [0.0 , 1.0]
        gradient.startPoint = CGPoint(x: 0.0, y: 1.0)
        gradient.endPoint = CGPoint(x: 0.7, y: 1.0)
        gradient.frame = CGRect(x: 0.0, y: 0.0, width: forView.frame.size.width, height: forView.frame.size.height)
        
        return gradient
    }
    
    
}
