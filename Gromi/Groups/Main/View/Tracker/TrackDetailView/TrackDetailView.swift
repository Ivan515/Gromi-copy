//
//  TrackDetailView.swift
//  Gromi
//
//  Created by Ivan Apet on 20.12.21.
//

import UIKit

protocol TrackDetailDelegate: AnyObject {
    func openDetails(state: TrackDetailView.State)
}

class TrackDetailView: BaseNibView {

    enum State {
        case trees
        case days
        case seeds
        
        var color: UIColor {
            switch self {
            case .trees: return UIColor().hex("D751C9")
            case .days: return UIColor().hex("2BACE3")
            case .seeds: return UIColor().hex("11AF39")
            }
        }
        
        var icon: UIImage {
            switch self {
            case .trees: return R.image.treesButton()!
            case .days: return R.image.dayssButton()!
            case .seeds: return R.image.seedsButton()!
            }
        }
        
        var title: String {
            switch self {
            case .trees: return "Trees".localized
            case .days: return "DaysInRaw".localized
            case .seeds: return "Seeds".localized
            }
        }
        
        var firstText: String {
            switch self {
            case .trees: return "GrownTrees".localized
            case .days: return "CurrentRes".localized
            case .seeds: return "EarnedToday".localized
            }
        }
        
        var secondText: String {
            switch self {
            case .trees: return "DeadTrees".localized
            case .days: return "YourRecord".localized
            case .seeds: return "OverAll".localized
            }
        }
        
        var firstValue: Int {
            switch self {
            case .trees: return DatabaseManager.shared.getAllCompletedTasks().count
            case .days: return UserDefaults.standard.get(key: .currentDayNumber) as? Int ?? 1
            case .seeds: return UserDefaults.standard.get(key: .seedsInDay) as? Int ?? 0
            }
        }
        
        var secondValue: Int {
            switch self {
            case .trees: return DatabaseManager.shared.getAllDeadTasks().count
            case .days: return UserDefaults.standard.get(key: .recordDayNumber) as? Int ?? 1
            case .seeds: return UserDefaults.standard.get(key: .seedsCount) as? Int ?? 0
             }
        }
        
        var firstIcon: UIImage {
            switch self {
            case .trees: return R.image.grownTreesIC()!
            case .days: return R.image.currentResultIc()!
            case .seeds: return R.image.seedsTracker()!
            }
        }
        
        var secIcon: UIImage {
            switch self {
            case .trees: return R.image.deadTreesIc()!
            case .days: return R.image.recordResultIc()!
            case .seeds: return R.image.seedsTracker()!
            }
        }
    }
  
    @IBOutlet weak var iconImg: UIImageView!
    @IBOutlet weak var lbl: UILabel!
    @IBOutlet weak var btn: UIButton!
    
    weak var delegate: TrackDetailDelegate?
    var state: TrackDetailView.State!
    
    private var isFirst = true
    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        if isFirst {
            configure()
        }
        isFirst = false
    }
    
    @IBAction func btnAction(_ sender: Any) {
        delegate?.openDetails(state: state)
    }
    
    func set(state: TrackDetailView.State, delegate: TrackDetailDelegate) {
        self.state = state
        self.delegate = delegate
        lbl.textColor = state.color
        lbl.text = state == .seeds ? "\(state.secondValue)" : "\(state.firstValue)"
        iconImg.image = state.icon
    }
    
}

extension TrackDetailView {
    func configure() {
        lbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        backgroundColor = .clear
        btn.setTitle("", for: .normal)
    }
}
