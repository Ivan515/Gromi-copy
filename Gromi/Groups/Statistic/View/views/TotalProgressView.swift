//
//  TotalProgressView.swift
//  Gromi
//
//  Created by Ivan Apet on 18.02.21.
//

import UIKit

class TotalProgressView: UIView {

    @IBOutlet weak var circleView: UIView!
    @IBOutlet weak var affirmationCircleView: UIView!
    @IBOutlet weak var affirmationValueLbl: UILabel!
    @IBOutlet weak var breathCircleView: UIView!
    @IBOutlet weak var breathValueLbl: UILabel!
    @IBOutlet weak var totalLbl: UILabel!
    
    private var isfirst = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    

}

extension TotalProgressView {
    func configure() {
        baseConfig()
        circleView.baseConfig(isRound: true)
        
        affirmationCircleView.makeRound()
        affirmationCircleView.backgroundColor = .affirmationsColor
        breathCircleView.makeRound()
        breathCircleView.backgroundColor = .breathColor
    }
}
