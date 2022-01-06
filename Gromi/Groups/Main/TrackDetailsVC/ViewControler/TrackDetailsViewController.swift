//
//  TrackDetailsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 20.12.21.
//

import UIKit

class TrackDetailsViewController: UIViewController {

    
    @IBOutlet weak var headerView: MainViewTracker!
    @IBOutlet weak var mainView: TrackAllDcetailsView!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    
    var state: TrackDetailView.State!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if topConstraint.constant != 146 {
            UIView.animate(withDuration: 0.3) {
                self.topConstraint.constant = 146
                self.view.layoutIfNeeded()
            }
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        UIView.animate(withDuration: 0.3) {
            self.topConstraint.constant = -146
            self.view.layoutIfNeeded()
        }
    }
}

extension TrackDetailsViewController {
    func configure() {
        view.backgroundColor = .black.withAlphaComponent(0.7)
        topConstraint.constant = -SCREEN_SIZE.height
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(close))
        view.addGestureRecognizer(tap)
        view.isUserInteractionEnabled = true
        
        mainView.backgroundColor = .mainColor
        mainView.set(state: state)
        
        headerView.isNeedShadow = false
        headerView.delegate = self
    }
    
    @objc func close() {
        dismiss(animated: true)
    }
}

extension TrackDetailsViewController: MainViewTrackerDelegate {
    func openDetails(state: TrackDetailView.State) {
        if state == self.state {
            close()
            return
        }
        self.state = state
        mainView.set(state: state)
    }
}
