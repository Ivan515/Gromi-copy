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
    
    func set(isCompleted: Bool) {
        titleLbl.text = isCompleted ? "Collect_coins".localized : "Choose_tree_description".localized
    }
    
}

extension TreesInfoTableCell {
    func configure() {
        selectionStyle = .none
        backgroundColor = .mainColor
    }
}
