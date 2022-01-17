//
//  RegularityCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 14.01.22.
//

import UIKit

class RegularityCollectionCell: UICollectionViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var mainImg: UIImageView!
    @IBOutlet weak var botTextLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

}

extension RegularityCollectionCell {
    func configure() {
        backgroundColor = .mainColor
        
        titleLbl.configure(config: .viewControllerTitle)
        descrLbl.configure(config: .descr)
        botTextLbl.configure(config: .onboardDescr)
    }
}
