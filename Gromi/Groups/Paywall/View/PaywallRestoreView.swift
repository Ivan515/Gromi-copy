//
//  PaywallRestoreView.swift
//  Gromi
//
//  Created by Ivan Apet on 16.02.22.
//

import UIKit

class PaywallRestoreView: BaseNibView {
    
    @IBOutlet weak var termsBtn: UIButton!
    @IBOutlet weak var privacyBtn: UIButton!

    let lang = UserDefaults.standard.get(key: .appLanguage) as? String ?? "en"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    @IBAction func termsAction(_ sender: Any) {
        if let url = lang == "en" ? URL(string: termsEnURL) : URL(string: termsRuURL)  {
            UIApplication.shared.open(url)
        }

    }
    
    @IBAction func privacyAction(_ sender: Any) {
        if let url = lang == "en" ? URL(string: privacyEnURL) : URL(string: privacyRuURL)  {
            UIApplication.shared.open(url)
        }
    }
    

}

extension PaywallRestoreView {
    func configure() {
        let color = UIColor().hex("7987A2")
        
        termsBtn.setTitle("Terms".localized, for: .normal)
        termsBtn.titleLabel?.numberOfLines = 0
        termsBtn.titleLabel?.textAlignment = .center
        termsBtn.titleLabel?.font = UIFont.systemFont(ofSize: 9, weight: .medium)
        termsBtn.setTitleColor(color, for: .normal)
        
        privacyBtn.setTitle("Privacy".localized, for: .normal)
        privacyBtn.titleLabel?.numberOfLines = 0
        privacyBtn.titleLabel?.textAlignment = .center
        privacyBtn.titleLabel?.font = UIFont.systemFont(ofSize: 9, weight: .medium)
        privacyBtn.setTitleColor(color, for: .normal)
    }
}
