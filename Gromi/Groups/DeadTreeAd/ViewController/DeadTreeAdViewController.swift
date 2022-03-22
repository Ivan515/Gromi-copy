//
//  DeadTreeAdViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 4.03.22.
//

import UIKit
import Appodeal

protocol DeadTreeAdViewControllerDelegate: AnyObject {
    func makeTreeAlive(model: TaskModel)
}

class DeadTreeAdViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var desrcLbl: UILabel!
    @IBOutlet weak var gradientView: UIView!
    
    @IBOutlet weak var videoBackView: UIView!
    @IBOutlet weak var videoBtn: UIButton!
    
    @IBOutlet weak var skipBackView: UIView!
    @IBOutlet weak var skipBtn: UIButton!
    
    
    private var isFirst = true
    var model: TaskModel!
    
    weak var delegate: DeadTreeAdViewControllerDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        
        DispatchQueue.main.async {
            self.videoBackView.configureBtnShadow(shadowRadius: 8)
            self.skipBackView.configureBtnShadow(shadowRadius: 8)
        }
        view.layoutIfNeeded()
        
        isFirst = false
    }
    
    @IBAction func videoAction(_ sender: Any) {
        if Appodeal.isReadyForShow(with: .rewardedVideo) {
            Appodeal.showAd(.rewardedVideo, rootViewController: self)
            Appodeal.setRewardedVideoDelegate(self)
            return
        }
        
        let alert = alert(title: "Wait".localized, message: "VideoDownloading".localized)
        alert.addAction(UIAlertAction(title: "Close".localized, style: .cancel, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    @IBAction func skipAction(_ sender: Any) {
        dismiss(animated: true)
    }

}

extension DeadTreeAdViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        mainView.baseConfig()
        mainView.clipsToBounds = true
//        gradientView.clipsToBounds = true
//        gradientView.customCorners(corners: [.layerMinXMinYCorner, .layerMaxXMinYCorner])
        
        skipBackView.baseConfig()
        skipBtn.baseConfig()
        
        videoBackView.baseConfig()
        videoBtn.baseConfig()
        
        videoBtn.backgroundColor = .mainBlue
        videoBtn.setTitle("WatchVideo".localized, for: .normal)
        videoBtn.setTitleColor(.white, for: .normal)
        videoBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        
        skipBtn.backgroundColor = .mainColor
        skipBtn.setTitle("Skip".localized, for: .normal)
        skipBtn.setTitleColor(.btnTextMainColor, for: .normal)
        skipBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        
        gradientView.backgroundColor = .clear
        gradientView.layer.insertSublayer(makeGradient(forView: gradientView), at: 0)
        
        titleLbl.font = UIFont.systemFont(ofSize: 24, weight: .semibold)
        titleLbl.textColor = .white
        titleLbl.text = "BackToLife".localized
        
        desrcLbl.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        desrcLbl.textColor = .white
        desrcLbl.text = "BackDescr".localized
    }
    
    func makeGradient(forView: UIView) -> CAGradientLayer {
        let gradient: CAGradientLayer = CAGradientLayer()

        gradient.colors = [UIColor().hex("00C6FB").cgColor, UIColor().hex("005BEA").cgColor]
        gradient.locations = [0.0 , 1.0]
        gradient.startPoint = CGPoint(x: 0.0, y: 1.0)
        gradient.endPoint = CGPoint(x: 0.6, y: 1.0)
        gradient.frame = CGRect(x: 0.0, y: 0.0, width: forView.frame.size.width, height: forView.frame.size.height)
        
        return gradient
    }
}

extension DeadTreeAdViewController: AppodealRewardedVideoDelegate {
    func rewardedVideoWillDismissAndWasFullyWatched(_ wasFullyWatched: Bool) {
        delegate?.makeTreeAlive(model: model)
        dismiss(animated: true)
    }
}
