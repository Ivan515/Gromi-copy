//
//  MainCollectionTableCell.swift
//  Gromi
//
//  Created by Ivan Apet on 12.02.21.
//

import UIKit

enum ContentState {
    case affirmations
    case breath
    
    func title() -> String {
        switch self {
        case .affirmations: return "Affirmations".localized
        case .breath: return "Breath".localized
        }
    }
    
    func color() -> UIColor {
        switch self {
        case .affirmations: return .affirmationsColor
        case .breath: return .breathColor
        }
    }
}

protocol CollectionDelegate: class {
    func seeAllAction()
    func playAffirmation(model: AffirmationModel)
}

class MainCollectionTableCell: UITableViewCell {

    @IBOutlet weak var colorView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var seeAllLbl: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    
    let data = Affirmations_Array
    
    weak var delegate: CollectionDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
//        configure()
    }
    
    @IBAction func seaAllAction(_ sender: Any) {
        //проверочка breath или affirmations
        delegate?.seeAllAction()
    }
    
    func set(state: ContentState) {
        titleLbl.text = state.title()
        colorView.backgroundColor = state.color()
        collectionView.reloadData()
    }
    
}

extension MainCollectionTableCell {
    func configure() {
        backgroundColor = .mainColor
        selectionStyle = .none
        
        titleLbl.textColor = .darkTextColor
        
        seeAllLbl.text = "See_all".localized
        
        colorView.baseConfig(isRound: true)
        
        collectionView.register(cellClass: AffirmationCollectionCell.self)
        
        configureCollectionLayout()
        
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    func configureCollectionLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 22
        layout.minimumInteritemSpacing = 22
        layout.sectionInset = UIEdgeInsets(top: 0, left: 22, bottom: 0, right: 22)
        layout.itemSize = CGSize(width: 100, height: 140)
        layout.scrollDirection = .horizontal
        collectionView.collectionViewLayout = layout
        
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
    }
    
}

extension MainCollectionTableCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return 3
        return data.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: AffirmationCollectionCell.self, indexPath: indexPath)
        cell.set(model: data[indexPath.row])
        return cell
    }
}

extension MainCollectionTableCell: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print(data[indexPath.row].makeFilePath())
        delegate?.playAffirmation(model: data[indexPath.row])
//        guard let url = Bundle.main.url(forResource: fileName, withExtension: "mp3") else { return }
    }
}
