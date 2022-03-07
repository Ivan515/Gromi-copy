//
//  OnboardingViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 19.03.21.
//

import UIKit
import CHIPageControl

struct OnboardModel {
    var img: UIImage
    var title: String
    var descr: String
}

class OnboardingViewController: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var customPageControllv1: CHIBasePageControl!
    @IBOutlet weak var customPageControll: CHIBasePageControl!
    
    
    @IBOutlet weak var actionView: UIView!
    @IBOutlet weak var actionBtn: UIButton!
    
    @IBOutlet weak var pageTopConstraint: NSLayoutConstraint!
    

    private var isFirst = true
    private var selectedMotivation: AffirmationModel?
    
    var data: [OnboardModel] = [
        .init(img: R.image.onboardTree1()!, title: "Onboard_title1".localized, descr: "Onboard_descr1".localized),
        .init(img: R.image.onboardTree2()!, title: "Onboard_title2".localized, descr: "Onboard_descr2".localized),
        .init(img: R.image.onboardTree3()!, title: "Onboard_title3".localized, descr: "Onboard_descr3".localized)
    ]
    
    var isNeedRC = true
    
    var isExp = true
    var pages: Int {
        return isExp ? 5 : 4
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configure()
        if isNeedRC {
            openLoading()
            NotificationCenter.default.addObserver(self, selector: #selector(remoteConfigUpdate), name: .remoteConfigUpdate, object: nil)
        } else {
            remoteConfigUpdate()
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        actionView.configureSmallShadow()
        isFirst = false
    }
    
    @objc func remoteConfigUpdate() {
        isExp = RemoteConfigManager.shared.getBoolValue(.newOnboarding)

        actionBtn.isHidden = isExp
        actionView.isHidden = isExp
        
        customPageControll.numberOfPages = pages
        customPageControll.radius = 5.5
        
        customPageControllv1.numberOfPages = pages
        customPageControllv1.radius = 11
        
        customPageControllv1.isHidden = isExp
        customPageControll.isHidden = !isExp
        
        collectionView.dataSource = self
        collectionView.delegate = self
    }
    
    func openLoading() {
        let vc = LoadingMainViewController()
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
    
    @IBAction func continueAction(_ sender: Any) {
        if customPageControllv1.currentPage == 3 {
            openFirstTask()
            return
        }
        collectionView.scrollToNextItem()
    }

    func openFirstTask() {
        let vc = NotificationAccessViewController.loadFromNib()
        vc.isExp = isExp
        vc.modalPresentationStyle = .overFullScreen
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension OnboardingViewController {
    func configure() {
        navigationController?.setNavigationBarHidden(true, animated: false)
        view.backgroundColor = .mainColor
        
        actionView.baseConfig()
//        actionBtn.baseConfig()
//        actionBtn.setTitleColor(.titleTextColor, for: .normal)
        actionBtn.setTitleColor(UIColor.btnTextMainColor.withAlphaComponent(0.7), for: .disabled)
        actionBtn.mainConfig(title: "Continue".localized)
        actionBtn.isEnabled = true
        
//        actionBtn.setTitle("Continue".localized, for: .normal)
        
        configureCollection()
        collectionView.register(cellClass: OnboardingCollectionCell.self)
        collectionView.register(cellClass: OnboardCollectionCellV2.self)
        
        collectionView.register(cellClass: OnboardingBreathCollectionCell.self)
        collectionView.register(cellClass: OnboardingMotivationCollectionCell.self)
        collectionView.register(cellClass: RegularityCollectionCell.self)
        collectionView.register(cellClass: OnboardHeadCollectionCell.self)
        collectionView.register(cellClass: OnboardBonusCollectionCell.self)
        
        
        
//        pageTopConstraint.constant = SCREEN_SIZE.height > 700 ? 64 : 20
        
//        customPageControll.borderWidth = 1
        
//        actionBtn.isHidden = isExp
//        actionView.isHidden = isExp
    }
    
    func configureCollection() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        layout.itemSize = CGSize(width: SCREEN_SIZE.width, height: SCREEN_SIZE.height)//collectionView.frame.size
        layout.scrollDirection = .horizontal
        collectionView.collectionViewLayout = layout
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.isPagingEnabled = true
    }
}


extension OnboardingViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return isExp ? 5 : 4
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        var cell: UICollectionViewCell!
        if isExp {
            switch indexPath.row {
            case 0:
                cell = collectionView.dequeueReusableCell(ofType: OnboardingBreathCollectionCell.self, indexPath: indexPath)
            case 1:
                cell = collectionView.dequeueReusableCell(ofType: OnboardingMotivationCollectionCell.self, indexPath: indexPath)
                (cell as! OnboardingMotivationCollectionCell).delegate = self
            case 2:
                cell = collectionView.dequeueReusableCell(ofType: RegularityCollectionCell.self, indexPath: indexPath)
                if let m = selectedMotivation {
                    (cell as! RegularityCollectionCell).setImg(model: m)
                }
            case 3:
                cell = collectionView.dequeueReusableCell(ofType: OnboardHeadCollectionCell.self, indexPath: indexPath)
            case 4:
                cell = collectionView.dequeueReusableCell(ofType: OnboardBonusCollectionCell.self, indexPath: indexPath)
                (cell as! OnboardBonusCollectionCell).delegate = self
            default: cell = UICollectionViewCell()
            }
        } else {
            cell = collectionView.dequeueReusableCell(ofType: OnboardCollectionCellV2.self, indexPath: indexPath)
            (cell as! OnboardCollectionCellV2).set(index: indexPath.row)
        }
        AnalyticsManager.shared.logEvent(name: "Onboarding", properties: ["open":"\(indexPath.row)"]) //Analytycs#
        return cell
    }
}

extension OnboardingViewController: UICollectionViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let total = scrollView.contentSize.width - scrollView.bounds.width
        let offset = scrollView.contentOffset.x
        let percent = Double(offset / total)
        
        let progress = percent * Double(pages - 1)
        
        if isExp {
            customPageControll.isHidden = progress > 3
        }
        customPageControllv1.progress = progress
        customPageControll.progress = progress
    }
}

extension OnboardingViewController: OnboardMotivationDelegate {
    func affirmationSelected(model: AffirmationModel) {
        self.selectedMotivation = model
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if let cell = self.collectionView.cellForItem(at: [0,2]) as? RegularityCollectionCell {
                cell.setImg(model: model)
            }
        }
        
    }
}

extension OnboardingViewController: OnboardEndDelegate {
    func endOnboarding() {
        openFirstTask()
    }
}
