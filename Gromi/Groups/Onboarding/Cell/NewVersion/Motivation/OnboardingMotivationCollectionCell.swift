//
//  OnboardingMotivationCollectionCell.swift
//  Gromi
//
//  Created by Ivan Apet on 14.01.22.
//

import UIKit

protocol OnboardMotivationDelegate: AnyObject {
    func affirmationSelected(model: AffirmationModel)
}

class OnboardingMotivationCollectionCell: UICollectionViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var botTextLbl: UILabel!
    @IBOutlet weak var botSelectedTextLbl: UILabel!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var botConstraint: NSLayoutConstraint!
    
    lazy var data: [AffirmationModel] = [
        .init(title: .afSuccess, image: R.image.success()!, fileName: .success, bigImg: R.image.sucessBig()!, smallImg: UIImage(named: "SuccessSm")!),
        .init(title: .afLove, image: R.image.love()!, fileName: .love, bigImg: R.image.loveBig()!, smallImg: UIImage(named: "LoveSm")!),
        .init(title: .afMoney, image: R.image.money()!, fileName: .money, bigImg: R.image.moneyBig()!, smallImg: UIImage(named: "MoneySm")!),
        .init(title: .afRelieve, image: R.image.releive()!, fileName: .relieve, bigImg: R.image.anxietyBig()!, smallImg: UIImage(named: "ReleiveSm")!),
        .init(title: .afConfidence, image: R.image.confidence()!, fileName: .confidence, bigImg: R.image.confidanceBig()!, smallImg: UIImage(named: "SuccessSm")!),
        .init(title: .afMindfulness, image: R.image.mindfulness()!, fileName: .mindfulness, bigImg: R.image.mindfullnessBig()!, smallImg: UIImage(named: "MindfulnessSm")!),
    ]
    
    weak var delegate: OnboardMotivationDelegate?
    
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
        titleLbl.text = "Onboard_Motivation_title".localized
        
        botTextLbl.configure(config: .onboardDescr)
        botTextLbl.text = "Onboard_bot_text".localized
        
        collectionView.backgroundColor = .clear
        
        collectionView.register(cellClass: AffirmationCollectionCell.self)
        configureLayout()
        collectionView.delegate = self
        collectionView.dataSource = self
        
        
        botSelectedTextLbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        botSelectedTextLbl.text = "Onboard_bot_selected".localized
        
        let gradient = getGradientLayer(bounds: botSelectedTextLbl.bounds)
        botSelectedTextLbl.textColor = gradientColor(bounds: botSelectedTextLbl.bounds, gradientLayer: gradient)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.01) {
            self.collectionView.delegate?.collectionView?(self.collectionView, didSelectItemAt: [0,0])
        }
        
        topConstraint.constant = SCREEN_SIZE.height < 800 ? 61 : 98
        botConstraint.constant = SCREEN_SIZE.height < 800 ? 91 : 136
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
        delegate?.affirmationSelected(model: data[indexPath.row])
    }
}
