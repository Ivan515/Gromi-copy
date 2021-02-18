//
//  AllAffirmationsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

class AllAffirmationsViewController: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    let data = Affirmations_Array

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }

}

extension AllAffirmationsViewController {
    func configure() {
        title = "Affirmations".localized
        view.backgroundColor = .mainColor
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
        layout.sectionInset = UIEdgeInsets(top: 18, left: 20, bottom: 18, right: 20)
        layout.itemSize = makeCellSize()
        collectionView.collectionViewLayout = layout
    }
    
    func makeCellSize() -> CGSize {
        let itemWidth = (SCREEN_SIZE.width - 40 - 38) / 3
        return CGSize(width: itemWidth, height: 140)
    }
}

extension AllAffirmationsViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return data.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: AffirmationCollectionCell.self, indexPath: indexPath)
//        cell.set()
        cell.set(model: data[indexPath.row])
        return cell
    }
}

extension AllAffirmationsViewController: UICollectionViewDelegate {
    
}
