//
//  DateSelectorView.swift
//  Gromi
//
//  Created by Ivan Apet on 18.02.21.
//

import UIKit

class DateSelectorView: UIView {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var leftArrow: UIImageView!
    @IBOutlet weak var rightArrow: UIImageView!

    let activeColor = #colorLiteral(red: 0.1235336438, green: 0.1913871765, blue: 0.30323717, alpha: 1)
    let disabledColor = #colorLiteral(red: 0.4638357162, green: 0.5419210792, blue: 0.6547273993, alpha: 1)
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

}

extension DateSelectorView {
    func configure() {
        leftArrow.tintColor = activeColor
        rightArrow.tintColor = activeColor
        titleLbl.textColor = activeColor
    }
}
