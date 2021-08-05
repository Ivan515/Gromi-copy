//
//  CommingSoon.swift
//  Gromi
//
//  Created by Ivan Apet on 5.08.21.
//

import UIKit

class CommingSoon: BaseNibView {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var textLbl: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

}

extension CommingSoon {
    func configure() {
        mainView.baseConfig()
        textLbl.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        textLbl.text = "Coming_soon".localized
//        baseConfig()
//        configureShadow()
    }
}
