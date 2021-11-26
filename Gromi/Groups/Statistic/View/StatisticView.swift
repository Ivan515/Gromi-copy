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
    
    
    private var model: BaseViewModel!
    private var isFirst: Bool = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        isFirst = false
        configure()
        mainBackView.baseConfig()
        mainBackView.configureSmallShadow(blackOpacity: 0.7)
        
//        separatorView.baseConfig()
//        separatorView.configureShadow()
    }
    
    func set(model: BaseViewModel) {
        titleView.backgroundColor = model.color
        self.model = model
        configureTexts()
    }
    
    func setData(timeString: String, times: Int) {
        totalValueLbl.text = timeString
        sessionsValueLbl.text = "\(times)"
        
        // быстрый костылёк
        totalValueLbl.changeFont(ofText: "h", with: UIFont.systemFont(ofSize: 24, weight: .light))
        totalValueLbl.changeFont(ofText: "m", with: UIFont.systemFont(ofSize: 24, weight: .light))
        totalValueLbl.changeFont(ofText: "s", with: UIFont.systemFont(ofSize: 24, weight: .light))
        totalValueLbl.changeFont(ofText: "ч", with: UIFont.systemFont(ofSize: 24, weight: .light))
        totalValueLbl.changeFont(ofText: "м", with: UIFont.systemFont(ofSize: 24, weight: .light))
        totalValueLbl.changeFont(ofText: "с", with: UIFont.systemFont(ofSize: 24, weight: .light))
    }
}

extension StatisticView {
    func configure() {
        titleLbl.textColor = .titleTextColor
        titleView.makeRound()
        totalLbl.textColor = UIColor().hex("7987A2")
        sessionLbl.textColor = UIColor().hex("7987A2")
        totalValueLbl.textColor = .titleTextColor
        sessionsValueLbl.textColor = .titleTextColor
        
        mainView.baseConfig()
    }
    
    func configureTexts() {
        totalLbl.text = "Total".localized
        sessionLbl.text = "Sessions".localized
        titleLbl.text = model.title.localized
    }
}

