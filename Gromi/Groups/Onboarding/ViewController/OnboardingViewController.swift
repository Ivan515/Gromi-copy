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
    @IBOutlet weak var customPageControll: CHIBasePageControl!
    
    
    @IBOutlet weak var actionView: UIView!
    @IBOutlet weak var actionBtn: UIButton!
    
    @IBOutlet weak var pageTopConstraint: NSLayoutConstraint!

    private var isFirst = true
    
    var data: [OnboardModel] = [
        .init(img: R.image.onboardTree1()!, title: "Onboard_title1".localized, descr: "Onboard_descr1".localized),
        .init(img: R.image.onboardTree2()!, title: "Onboard_title2".localized, descr: "Onboard_descr2".localized),
        .init(img: R.image.onboardTree3()!, title: "Onboard_title3".localized, descr: "Onboard_descr3".localized)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        customPageControll.numberOfPages = 3
//        customPageControll.progress = 0.5
        configure()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if isFirst == false {return}
        actionView.configureSmallShadow()
        isFirst = false
    }
    
    @IBAction func continueAction(_ sender: Any) {
        if customPageControll.currentPage == 2 {
//            UserDefaults.standard.save(value: true, key: .isOnboardingDone)
            let motivationVC = MotivationViewController.loadFromNib()
            motivationVC.modalPresentationStyle = .overFullScreen
            present(motivationVC, animated: true, completion: nil)
            return
        }
        collectionView.scrollToNextItem()

    }

}

extension OnboardingViewController {
    func configure() {
        view.backgroundColor = .mainColor
        
        actionView.baseConfig()
        actionBtn.baseConfig()
        actionBtn.setTitleColor(.titleTextColor, for: .normal)
        actionBtn.setTitleColor(UIColor.textMainColor.withAlphaComponent(0.7), for: .disabled)
        
        actionBtn.isEnabled = true
        
        actionBtn.setTitle("Continue".localized, for: .normal)
        
        configureCollection()
        collectionView.register(cellClass: OnboardingCollectionCell.self)
        collectionView.dataSource = self
        collectionView.delegate = self
        
        pageTopConstraint.constant = SCREEN_SIZE.height > 700 ? 64 : 20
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
        return 3
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: OnboardingCollectionCell.self, indexPath: indexPath)
        cell.set(model: data[indexPath.row])
        return cell
    }
}

extension OnboardingViewController: UICollectionViewDelegate {
//    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
//        let pageWidth = collectionView.frame.size.width
//        let index = Int(collectionView.contentOffset.x / pageWidth)
////        pageControll.currentPage = index
//        customPageControll.set(progress: index, animated: true)
//        
//        
//    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let total = scrollView.contentSize.width - scrollView.bounds.width
        let offset = scrollView.contentOffset.x
        let percent = Double(offset / total)
        
        let progress = percent * Double(3 - 1)
        
        
        customPageControll.progress = progress
    }
}
