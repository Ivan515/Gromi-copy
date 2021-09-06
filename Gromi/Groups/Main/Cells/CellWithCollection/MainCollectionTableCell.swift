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
    func seeAllAction(state: ContentState)
    func playAffirmation(model: AffirmationModel)
    func openBreathing(model: BreathBaseModel)
}

class MainCollectionTableCell: UITableViewCell {

    @IBOutlet weak var colorView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var seeAllLbl: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var colorImage: UIImageView!
    @IBOutlet weak var colorCircleView: UIView!
    
    var affirmData = Affirmations_Array
    var breathData = GetBreathModels()
    
    weak var delegate: CollectionDelegate?
    
    private var state: ContentState!
    
    var cicrleColor: UIColor!
    
    override func awakeFromNib() {
        super.awakeFromNib()
//        configure()
    }
    
    @IBAction func seaAllAction(_ sender: Any) {
        delegate?.seeAllAction(state: state)
    }
    
    func set(state: ContentState) {
        self.state = state
        
        titleLbl.text = state.title()
//        colorView.backgroundColor = state.color()
        collectionView.reloadData()
        
//        colorImage.image = state == .affirmations ? R.image.orangeDot()! : R.image.blueDot()!
        

        cicrleColor = state == .affirmations ? .affirmationsColor : .breathColor
    }

}

extension MainCollectionTableCell {
    func configure() {
        backgroundColor = .mainColor
        selectionStyle = .none
        
        titleLbl.textColor = .darkTextColor
        
        colorCircleView.baseConfig(isRound: true)
        colorCircleView.backgroundColor = cicrleColor
        
        seeAllLbl.text = "See_all".localized
        
        colorView.backgroundColor = .clear
//        colorView.baseConfig(isRound: false)
//        colorImage.isHidden = true
        
        collectionView.register(cellClass: AffirmationCollectionCell.self)
        
        configureCollectionLayout()
        
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    func configureCollectionLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 14 
        layout.minimumInteritemSpacing = 20
        layout.sectionInset = UIEdgeInsets(top: 0, left: 14, bottom: 0, right: 14)
        layout.itemSize = CGSize(width: 100, height: 140)
        layout.scrollDirection = .horizontal
        collectionView.collectionViewLayout = layout
        
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
    }
    
}

extension MainCollectionTableCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return state == .affirmations ? affirmData.count : breathData.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: AffirmationCollectionCell.self, indexPath: indexPath)
        state == .affirmations ? cell.set(model: affirmData[indexPath.row]) : cell.setBreathModel(model: breathData[indexPath.row])
        return cell
    }
}

extension MainCollectionTableCell: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if state == .affirmations {
            delegate?.playAffirmation(model: affirmData[indexPath.row])
        } else {
            delegate?.openBreathing(model: breathData[indexPath.row])
        }
    }
}
