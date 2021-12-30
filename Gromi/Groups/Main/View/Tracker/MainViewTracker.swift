//
//  MainViewTracker.swift
//  Gromi
//
//  Created by Ivan Apet on 20.12.21.
//

import UIKit

protocol MainViewTrackerDelegate: AnyObject {
    func openDetails(state: TrackDetailView.State)
}

class MainViewTracker: BaseNibView {
    
    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var treesDatailsView: TrackDetailView!
    @IBOutlet weak var daysDetailsView: TrackDetailView!
    @IBOutlet weak var seedsDetailsView: TrackDetailView!

    private var isFirst = true
    
    weak var delegate: MainViewTrackerDelegate?
    var isNeedShadow = true
    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        if isFirst {
            configure()
        }
        isFirst = false
    }
    
    func set(delegate: MainViewTrackerDelegate, isShow: Bool) {
        isHidden = !isShow
        self.delegate = delegate
    }
    
    func reload() {
        treesDatailsView.set(state: .trees, delegate: self)
        daysDetailsView.set(state: .days, delegate: self)
        seedsDetailsView.set(state: .seeds, delegate: self)
    }

}

extension MainViewTracker {
    func configure() {
        backView.backgroundColor = .mainColor
        if isNeedShadow {
            configureSmallShadow()
        }
        reload()
    }
}

extension MainViewTracker: TrackDetailDelegate {
    func openDetails(state: TrackDetailView.State) {
        delegate?.openDetails(state: state)
    }
}
