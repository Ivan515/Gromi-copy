//
//  AllBreathViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 18.03.21.
//

import UIKit

class AllBreathViewController: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    let data = GetBreathModels()
    
    var isTask = false
    
    var isOnboard = false
    
    var breathPlayerDelegate: OnboardingDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }

}

extension AllBreathViewController {
    func configure() {
        navigationController?.setNavigationBarHidden(false, animated: false)
        view.backgroundColor = .mainColor
        title = "Breath".localized
        
        collectionView.backgroundColor = .clear
        
        collectionView.register(cellClass: TitleInfoCollectionCell.self)
        collectionView.register(cellClass: AffirmationCollectionCell.self)
        
        collectionView.register(TitleInfoCollectionCell.self, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "TitleView")
        
        configureLayout()
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    func configureLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 19
        layout.minimumInteritemSpacing = 19
        layout.sectionInset = UIEdgeInsets(top: 18, left: 20, bottom: 18, right: 20)
        layout.itemSize = makeCellSize()
        collectionView.collectionViewLayout = layout
    }
    
    func makeCellSize() -> CGSize {
        var itemWidth = (SCREEN_SIZE.width - 40 - 38) / 3
        if SCREEN_SIZE.width > 400, SCREEN_SIZE.width != 414 {
            itemWidth = 115
        }
        return CGSize(width: itemWidth, height: 140)
    }
}

extension AllBreathViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        return CGSize(width: SCREEN_SIZE.width, height: 100)
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return data.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: AffirmationCollectionCell.self, indexPath: indexPath)
        cell.setBreathModel(model: data[indexPath.row])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        switch kind {
        case UICollectionView.elementKindSectionHeader:
            let headerView = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: "TitleView", for: indexPath) as! TitleInfoCollectionCell
            headerView.set(text: "Breath_descr".localized)
            return headerView
        default:
            assert(false, "Unexpected element kind")
            return UICollectionReusableView()
        }
    }

}

extension AllBreathViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let vc = BreathViewController.loadFromNib()
        vc.model = data[indexPath.row]
        vc.isTask = isTask
        vc.isOnboard = isOnboard
        vc.delegate = breathPlayerDelegate
        navigationController?.pushViewController(vc, animated: true)
//        vc.modalPresentationStyle = .overFullScreen
//        present(vc, animated: true) {
//            self.navigationController?.popViewController(animated: false)
//        }
        
        
    }
}
