//
//  ViewWithTextField.swift
//  Gromi
//
//  Created by Ivan Apet on 4.03.21.
//

import UIKit

class ViewWithTextField: BaseNibView {

    @IBOutlet weak var textField: UITextField!
    @IBOutlet weak var validationIcon: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func setPlaceholder(_ text: String) {
        textField.placeholder = text
    }
}

extension ViewWithTextField {
    func configure() {
        textField.baseConfig()
        baseConfig()
    }
}

extension UITextField {
    func baseConfig() {
        textColor = .darkTextColor
        font = UIFont.systemFont(ofSize: 18, weight: .regular)
        attributedPlaceholder = NSAttributedString(string: "placeholder text",
                                                   attributes: [NSAttributedString.Key.foregroundColor: UIColor.textMainColor])

        setLeftPaddingPoints(16)
    }
    
    func setLeftPaddingPoints(_ amount:CGFloat){
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.leftView = paddingView
        self.leftViewMode = .always
    }
    
    func setRightPaddingPoints(_ amount:CGFloat) {
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.rightView = paddingView
        self.rightViewMode = .always
    }
}
