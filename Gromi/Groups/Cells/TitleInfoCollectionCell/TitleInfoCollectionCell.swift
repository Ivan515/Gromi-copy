//
//  TitleInfoCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 18.03.21.
//

import UIKit

class TitleInfoCollectionCell: UICollectionViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    private var lbl: UILabel!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    
    func set(text: String) {
        lbl.text = text
    }
}

extension TitleInfoCollectionCell {
    func configure() {
        backgroundColor = .clear
        
        let title = UILabel(frame: CGRect(x: 30, y: 0, width: SCREEN_SIZE.width-60, height: 80))
        title.configure(config: .descr)
        title.textAlignment = .center
        title.numberOfLines = 0
        self.lbl = title
        
        addSubview(title)
    }
}
