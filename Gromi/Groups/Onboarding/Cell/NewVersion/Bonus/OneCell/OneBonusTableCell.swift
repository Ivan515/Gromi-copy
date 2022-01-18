//
//  OneBonusTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 18.01.22.
//

import UIKit

class OneBonusTableCell: UITableViewCell {
    
    @IBOutlet weak var iconImg: UIImageView!
    @IBOutlet weak var titleLbl: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

    func set(img: UIImage, title: String) {
        iconImg.image = img
        titleLbl.text = title
    }
    
}

extension OneBonusTableCell {
    func configure() {
        selectionStyle = .none
        titleLbl.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        titleLbl.textColor = UIColor().hex("23314B")
    }
}
