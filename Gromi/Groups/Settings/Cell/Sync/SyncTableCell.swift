//
//  SyncTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 4.03.21.
//

import UIKit

class SyncTableCell: UITableViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var topView: InfoView!

    private var isFirst = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        mainView.configureSmallShadow()
        isFirst = false
    }
    
}

extension SyncTableCell {
    func configure() {
        selectionStyle = .none
        mainView.baseConfig()
        backgroundColor = .mainColor
        
        titleLbl.text = "Apple Health"
        
        topView.set(title: "Sync".localized, state: .sswitch) { isOn in
            print("topview tap")
        }
        topView.makeCorners()
    }
}
