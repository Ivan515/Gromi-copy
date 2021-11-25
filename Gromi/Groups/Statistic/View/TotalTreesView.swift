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
        mainView.baseConfig()
        grownTxtLbl.font = UIFont.systemFont(ofSize: 15)
        grownTxtLbl.textColor = UIColor().hex("7987A2")
        grownTxtLbl.text = "GrownTrees".localized
        
        grownValueLbl.font = UIFont.systemFont(ofSize: 34, weight: .light)
        grownValueLbl.textColor = UIColor().hex("23314B")
        
        deadTxtLbl.font = UIFont.systemFont(ofSize: 15)
        deadTxtLbl.textColor = UIColor().hex("7987A2")
        deadTxtLbl.text = "WitheredTrees".localized
        
        deadValueLbl.font = UIFont.systemFont(ofSize: 34, weight: .light)
        deadValueLbl.textColor = UIColor().hex("23314B")
    }
}
