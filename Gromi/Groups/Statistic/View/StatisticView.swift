//
//  StatisticView.swift
//  Gromi
//
//  Created by Ivan Apet on 18.02.21.
//

import UIKit

class StatisticView: BaseNibView {

    @IBOutlet weak var titleView: UIView!
    @IBOutlet weak var titleLbl: UILabel!

    @IBOutlet weak var mainBackView: UIView!
    @IBOutlet weak var mainView: UIView!
    
    @IBOutlet weak var totalLbl: UILabel!
    @IBOutlet weak var totalValueLbl: UILabel!
    
    @IBOutlet weak var sessionLbl: UILabel!
    @IBOutlet weak var sessionsValueLbl: UILabel!
    
    @IBOutlet weak var separatorView: UIView!
    
    
    private var isFirst: Bool = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        isFirst = false
        
        mainBackView.baseConfig()
        mainBackView.configureShadow()
        
//        separatorView.baseConfig()
//        separatorView.configureShadow()
    }
    
    func set(model: BaseViewModel) {
        titleView.backgroundColor = model.color
        titleLbl.text = model.title
    }
}

extension StatisticView {
    func configure() {
        titleView.makeRound()
        totalLbl.text = "Total"
        sessionLbl.text = "Sessions"
        
        mainView.baseConfig()
        
//        backgroundColor = .mainColor
    }
}

