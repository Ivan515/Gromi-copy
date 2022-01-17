//
//  OnboardingMotivationCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 14.01.22.
//

import UIKit

class OnboardingMotivationCollectionCell: UICollectionViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var botTextLbl: UILabel!
    
    let data = Affirmations_Array
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

}

extension OnboardingMotivationCollectionCell {
    func configure() {
        backgroundColor = .mainColor
        titleLbl.configure(config: .viewControllerTitle)
        titleLbl.numberOfLines = 0
        
        collectionView.backgroundColor = .clear
        
        collectionView.register(cellClass: AffirmationCollectionCell.self)
        configureLayout()
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    func configureLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 19
        layout.minimumInteritemSpacing = 19
        layout.sectionInset = UIEdgeInsets(top: 10, left: 20, bottom: 18, right: 20)
        layout.itemSize = makeCellSize()
        collectionView.collectionViewLayout = layout
        collectionView.isScrollEnabled = false
    }
    
    func makeCellSize() -> CGSize {
        var itemWidth = (SCREEN_SIZE.width - 40 - 38) / 3
        if SCREEN_SIZE.width > 400, SCREEN_SIZE.width != 414 {
            itemWidth = 115
        }
        return CGSize(width: itemWidth, height: 140)
    }
}

extension OnboardingMotivationCollectionCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 6
    }
 
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: AffirmationCollectionCell.self, indexPath: indexPath)
        cell.set(model: data[indexPath.row])
        return cell
    }
}

extension OnboardingMotivationCollectionCell: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        for c in collectionView.visibleCells {
            let cc = c as! AffirmationCollectionCell
            cc.defState()
        }
        let cell = collectionView.cellForItem(at: indexPath) as! AffirmationCollectionCell
        cell.selectedState()
    }
}
