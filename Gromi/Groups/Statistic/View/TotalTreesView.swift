//
//  TotalTreesView.swift
//  Gromi
//
//  Created by Ivan Apet on 23.11.21.
//

import UIKit

class TotalTreesView: BaseNibView {
    
    @IBOutlet weak var grownValueLbl: UILabel!
    @IBOutlet weak var grownTxtLbl: UILabel!
    @IBOutlet weak var deadValueLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var deadTxtLbl: UILabel!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var heightConstraint: NSLayoutConstraint!
    
    override  func awakeFromNib() {
        super.awakeFromNib()
//        configure()
    }
    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        configure()
    }
    
    func setData(all: Int, dead: Int) {
        grownValueLbl.text = "\(all)"
        deadValueLbl.text = "\(dead)"
    }

}

extension TotalTreesView {
    func configure() {
//        mainView.baseConfig()
//        mainView.layer.borderWidth = 0
        mainView.backgroundColor = .mainColor
        grownTxtLbl.font = UIFont.systemFont(ofSize: 15)
        grownTxtLbl.textColor = UIColor().hex("7987A2")
        grownTxtLbl.text = "GrownTrees".localized.lowercased()
        
        grownValueLbl.font = UIFont.systemFont(ofSize: 34, weight: .light)
        grownValueLbl.textColor = UIColor().hex("23314B")
        
        deadTxtLbl.font = UIFont.systemFont(ofSize: 15)
        deadTxtLbl.textColor = UIColor().hex("7987A2")
        deadTxtLbl.text = "WitheredTrees".localized.lowercased()
        
        deadValueLbl.font = UIFont.systemFont(ofSize: 34, weight: .light)
        deadValueLbl.textColor = UIColor().hex("23314B")
        
        topConstraint.constant = SCREEN_SIZE.height > 812 ? 20 : 0
        heightConstraint.constant = SCREEN_SIZE.height > 812 ? 105 : 85
        
    }
}
