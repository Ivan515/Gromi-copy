//
//  NewTreesTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 23.02.21.
//

import UIKit

class NewTreesTableCell: UITableViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var seeAllLbl: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var mainColorView: UIView!
    
    private var isFirst = true

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        mainView.configureShadow()
        isFirst = false
    }
    
    func set() {
        
    }
    
}

extension NewTreesTableCell {
    func configure() {
        selectionStyle = .none
        mainView.baseConfig()
        mainColorView.baseConfig()
        backgroundColor = .mainColor
        
        titleLbl.text = "New_trees".localized
        seeAllLbl.text = "See_all".localized

        configureLayout()
        collectionView.register(cellClass: TreeCollectionCell.self)
        collectionView.dataSource = self
        collectionView.delegate = self
    }
    
    private func configureLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 16
        layout.minimumInteritemSpacing = 16
        layout.sectionInset = UIEdgeInsets(top: 0, left: 11, bottom: 0, right: 11)
        layout.itemSize = CGSize(width: 96, height: 112)
        layout.scrollDirection = .vertical
        collectionView.collectionViewLayout = layout
        collectionView.backgroundColor = .clear
    }
}

extension NewTreesTableCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 3
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: TreeCollectionCell.self, indexPath: indexPath)
        cell.set()
        return cell
    }
}

extension NewTreesTableCell: UICollectionViewDelegate {
    
}
