//
//  BreathInfoCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 9.03.21.
//

import UIKit

class BreathInfoCollectionCell: UICollectionViewCell {
    
    enum State {
        case selected
        case unSelected
    }

    @IBOutlet weak var mainImg: UIImageView!
    @IBOutlet weak var titleLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        clipsToBounds = false
    }
    
    func set(title: String, state: State) {
        titleLbl.text = title
        mainImg.image = state == .selected ? R.image.segmentSelected() : R.image.breathRectangle()
        titleLbl.font = UIFont.systemFont(ofSize: 18, weight: state == .selected ? .bold : .regular)
        titleLbl.textColor = state == .selected ? .titleTextColor : .textMainColor
    }

}
