//
//  BaseNibView.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

class BaseNibView: UIView, NibLoadableView {

    var contentView: UIView?

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    private func commonInit() {
        guard let view = instantiateFromNib(type(of: self).nibName) else {return}
        view.frame = self.bounds
        self.addSubview(view)
        contentView = view
    }

    func configureViews() {
        
    }
    
    func setupAppearance() {
        
    }

}
