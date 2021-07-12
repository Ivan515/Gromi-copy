//
//  TreesCollectionTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 24.02.21.
//

import UIKit

class TreesCollectionTableCell: UITableViewCell {
    
    @IBOutlet weak var shadowView: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    
    @IBOutlet weak var mainViewHeightConstraint: NSLayoutConstraint!

    private var isFirst = true
    
    weak var delegate: NewTreesDelegate?
    
    var task = TaskModel()
    var allTasks: [TaskModel] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        shadowView.configureShadow()
        isFirst = false
    }
    
    func set() {
        
    }
    
}

extension TreesCollectionTableCell {
    func configure() {
        selectionStyle = .none
        backgroundColor = .mainColor
        shadowView.baseConfig()
        
        allTasks = AllTasksArray
        allTasks.removeAll(where: {$0.id == 1})
        
        configureCollection()
        collectionView.register(cellClass: TreeCollectionCell.self)
        collectionView.dataSource = self
        collectionView.delegate = self
        
        let height = collectionView.collectionViewLayout.collectionViewContentSize.height
        mainViewHeightConstraint.constant = height
        
        layoutIfNeeded()
    }
    
    func configureCollection() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 16
        layout.minimumInteritemSpacing = 16
        layout.sectionInset = UIEdgeInsets(top: 20, left: 11, bottom: 20, right: 11)
        layout.itemSize = CGSize(width: 96, height: 112)
        layout.scrollDirection = .vertical
        collectionView.collectionViewLayout = layout
        collectionView.baseConfig()
    }
}

extension TreesCollectionTableCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return allTasks.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: TreeCollectionCell.self, indexPath: indexPath)
        cell.set(model: allTasks[indexPath.row], isCompleted: false)
        return cell
    }
}

extension TreesCollectionTableCell: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delegate?.openTreeDetails(model: allTasks[indexPath.row])
    }
}



