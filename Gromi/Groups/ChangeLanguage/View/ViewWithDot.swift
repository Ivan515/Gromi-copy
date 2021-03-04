//
//  ViewWithDot.swift
//  Gromi
//
//  Created by Ivan Apet on 4.03.21.
//

import UIKit

class ViewWithDot: BaseNibView {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var dotImgIc: UIImageView!
    
    private var isEnabled = false
    private var actionClosure: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

    @IBAction func makeAction(_ sender: Any) {
        if let action = actionClosure {
            action()
        }
    }
    
    func set(title: String, isEnabled: Bool, action: @escaping (() -> Void)) {
        titleLbl.text = title
        dotImgIc.isHidden = !isEnabled
        self.isEnabled = isEnabled
        self.actionClosure = action
    }
    
    func changeDot(isEnabled: Bool) {
        self.isEnabled = isEnabled
        dotImgIc.isHidden = !isEnabled
    }
}

extension ViewWithDot {
    func configure() {
        backgroundColor = .mainColor
        titleLbl.textColor = .titleTextColor
    }
}
