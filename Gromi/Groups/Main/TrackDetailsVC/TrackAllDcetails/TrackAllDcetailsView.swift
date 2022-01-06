//
//  TrackAllDcetailsView.swift
//  Gromi
//
//  Created by Ivan Apet on 20.12.21.
//

import UIKit

class TrackAllDcetailsView: BaseNibView {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var firstLbl: UILabel!
    @IBOutlet weak var secLbl: UILabel!
    @IBOutlet weak var firstValueLbl: UILabel!
    @IBOutlet weak var secValueLbl: UILabel!
    @IBOutlet weak var firstIconImg: UIImageView!
    @IBOutlet weak var secIconImg: UIImageView!

    @IBOutlet weak var triangleFirst: UIImageView!
    @IBOutlet weak var triangleSec: UIImageView!
    @IBOutlet weak var triangleThird: UIImageView!
    
    private var isFirst = true
    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        if isFirst {
            configure()
        }
        isFirst = false
    }
    
    func set(state: TrackDetailView.State) {
        titleLbl.text = state.title
        
        firstLbl.text = state.firstText
        secLbl.text = state.secondText
        
        firstValueLbl.textColor = state.color
        firstValueLbl.text = "\(state.firstValue)"
        
//        secValueLbl.font = state.secondValue > 0 ?
//        UIFont.systemFont(ofSize: 30, weight: .semibold) :
//        UIFont.systemFont(ofSize: 30, weight: .light)
//        secValueLbl.textColor = state.secondValue > 0 ? state.color : UIColor().hex("")
        secValueLbl.textColor = state.color
        secValueLbl.text = "\(state.secondValue)"
        if state == .trees {
            secValueLbl.textColor = UIColor().hex("")
        }
        
        firstIconImg.image = state.firstIcon
        secIconImg.image = state.secIcon
        
        mainView.layer.borderColor = state.color.cgColor
        triangleFirst.isHidden = state != .trees
        triangleSec.isHidden = state != .days
        triangleThird.isHidden = state != .seeds
    }
}

extension TrackAllDcetailsView {
    func configure() {
        backgroundColor = .mainColor
        mainView.backgroundColor = UIColor().hex("ECF2F8")
        mainView.layer.cornerRadius = 7
        mainView.layer.borderWidth = 1
                
        titleLbl.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        firstLbl.font = UIFont.systemFont(ofSize: 15)
        secLbl.font = UIFont.systemFont(ofSize: 15)
        
        firstValueLbl.font = UIFont.systemFont(ofSize: 30, weight: .light)
        secValueLbl.font = UIFont.systemFont(ofSize: 30, weight: .light)
        
        firstLbl.textColor = UIColor().hex("7987A2")
        secLbl.textColor = UIColor().hex("7987A2")
    }
}
