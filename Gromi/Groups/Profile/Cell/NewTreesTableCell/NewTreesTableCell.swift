//
//  NewTreesTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 23.02.21.
//

import UIKit

protocol NewTreesDelegate: class {
    func seeAllAction(isCompleted: Bool)
    func openTreeDetails(model: TaskModel, isCompleted: Bool)
}

extension NewTreesDelegate {
    func seeAllAction() {}
}

class NewTreesTableCell: UITableViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var seeAllLbl: UILabel!
    @IBOutlet weak var seeAllView: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var mainColorView: UIView!
    
    private var isFirst = true
    
    weak var delegate: NewTreesDelegate?
    
    var taskArr: [TaskModel] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
//        configure()
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
//        mainView.configureShadow()
        mainView.configureSmallShadow(blackOpacity: 0.7)
        isFirst = false
    }
    
    @IBAction func seeAllAction(_ sender: Any) {
        delegate?.seeAllAction(isCompleted: false)
    }
    
    func set(arr: [TaskModel]) {
        taskArr = arr
        collectionView.reloadData()
        seeAllView.isHidden = arr.count <= 3
    }
    
}

extension NewTreesTableCell {
    func configure() {
        titleLbl.text = "New_trees".localized
        seeAllLbl.text = "See_all".localized
        if collectionView.dataSource != nil {
            collectionView.reloadData()
            return
        }
        selectionStyle = .none
        mainView.baseConfig()
        mainColorView.baseConfig()
        backgroundColor = .mainColor
        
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
        return taskArr.count > 3 ? 3 : taskArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: TreeCollectionCell.self, indexPath: indexPath)
        cell.set(model: taskArr[indexPath.row], isCompleted: false)
        return cell
    }
}

extension NewTreesTableCell: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delegate?.openTreeDetails(model: taskArr[indexPath.row], isCompleted: false)
    }
}
