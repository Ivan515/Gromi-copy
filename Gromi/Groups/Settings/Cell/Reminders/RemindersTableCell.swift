//
//  RemindersTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 3.03.21.
//

import UIKit

class RemindersTableCell: UITableViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var topView: InfoView!
    @IBOutlet weak var botView: InfoView!

    private var isFirst = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        mainView.configureShadow()
        isFirst = false
    }
    
}

extension RemindersTableCell {
    func configure() {
        selectionStyle = .none
        mainView.baseConfig()
        backgroundColor = .mainColor
        
        titleLbl.text = "Reminders".localized
        
        topView.set(title: "Tree_reminders".localized, state: .sswitch) {
            print("topview tap")
        }
        
        botView.set(title: "Seed_collection".localized, state: .sswitch) {
            print("botview tap")
        }
        
        topView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        botView.customCorners(corners: [.layerMinXMaxYCorner, .layerMaxXMaxYCorner])
    }
}
