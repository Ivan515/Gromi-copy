//
//  TreesInfoTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 24.02.21.
//

import UIKit

class TreesInfoTableCell: UITableViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
}

extension TreesInfoTableCell {
    func configure() {
        selectionStyle = .none
        backgroundColor = .mainColor
        titleLbl.text = "Choose_tree_description".localized
    }
}
