//
//  AffirmationTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 19.02.21.
//

import UIKit

class AffirmationTableCell: UITableViewCell {
    
    enum Style {
        case selected
        case unSelected
        
        func font() -> UIFont {
            switch self {
            case .selected: return UIFont.systemFont(ofSize: 18, weight: .bold)
            case .unSelected: return UIFont.systemFont(ofSize: 18, weight: .regular)
            }
        }
    }

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var selectedView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

    func set(title: String) {
        titleLbl.text = title.localized
    }
    
    func configureStyle(_ style: Style) {
        titleLbl.font = style.font()
        selectedView.isHidden = style == .unSelected
    }
    
    
}

extension AffirmationTableCell {
    func configure() {
        backgroundColor = .clear
        selectedView.isHidden = true
        selectedView.baseConfig(isRound: true)
        selectedView.backgroundColor = .buttonOrange
        
        titleLbl.textColor = .darkTextColor
    }
}
