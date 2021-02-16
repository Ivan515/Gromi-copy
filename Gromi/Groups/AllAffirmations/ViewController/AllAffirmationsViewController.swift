//
//  AllAffirmationsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

class AllAffirmationsViewController: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }

}

extension AllAffirmationsViewController {
    func configure() {
        view.backgroundColor = .mainColor
        collectionView.backgroundColor = .clear
        
        collectionView.register(cellClass: AffirmationCollectionCell.self)
        configureLayout()
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    func configureLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 18
        layout.minimumInteritemSpacing = 18
        layout.sectionInset = UIEdgeInsets(top: 18, left: 21, bottom: 18, right: 21)
        layout.itemSize = makeCellSize()
        collectionView.collectionViewLayout = layout
    }
    
    func makeCellSize() -> CGSize {
        let itemWidth = (SCREEN_SIZE.width - 42 - 36) / 3
        return CGSize(width: itemWidth, height: 116)
    }
}

extension AllAffirmationsViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: AffirmationCollectionCell.self, indexPath: indexPath)
//        cell.set()
        return cell
    }
}

extension AllAffirmationsViewController: UICollectionViewDelegate {
    
}
