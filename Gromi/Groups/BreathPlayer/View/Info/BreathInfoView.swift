//
//  BreathInfoView.swift
//  Gromi
//
//  Created by Ivan Apet on 9.03.21.
//

import UIKit

protocol ChangeBreathModelDelegate: class {
    func changedBreath(model: BreathBaseModel)
    func startBreath()
}

class BreathInfoView: BaseNibView {

    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var descriptionView: UIView!
    @IBOutlet weak var descriptionLineView: UIView!
    
    @IBOutlet weak var heightConstraint: NSLayoutConstraint!
    
    private var selectedIndex = 0
    
    private var model: BreathBaseModel!
    private var data = GetBreathModels()
    
    weak var delegate: ChangeBreathModelDelegate?
    
    private var isFirst = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    
    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        makeDescriptionView()
        configure()
        isFirst = false
    }
    
    @IBAction func playAction(_ sender: Any) {
        delegate?.startBreath()
    }
    
    func set(model: BreathBaseModel) {
        self.model = model
    }

}

extension BreathInfoView {
    func configure() {
        mainView.backgroundColor = .mainColor
        mainView.makeSmallShadowOnTop(shadowColor: UIColor.white.withAlphaComponent(0.66))
        
        
        selectedIndex = data.firstIndex(where: {$0.name == model.name}) ?? 0
        configureCollection()
        collectionView.register(cellClass: BreathInfoCollectionCell.self)
        collectionView.delegate = self
        collectionView.dataSource = self
        
        descriptionView.backgroundColor = .clear
        
        collectionView.scrollToItem(at: [0,selectedIndex], at: .centeredHorizontally, animated: false)
        
        heightConstraint.constant = SCREEN_SIZE.height > 700 ? 314 : 280
    }
    
    func configureCollection() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 28, left: 26, bottom: 28, right: 26)
        layout.itemSize = CGSize(width: 140, height: 40)
        layout.scrollDirection = .horizontal
        collectionView.collectionViewLayout = layout
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
    }
    
    func configureDescription() {
//        descriptionView.addSubview(createDesrView(state: .inhale, x: descriptionView.center.x / 2))
//        descriptionView.addSubview(createDesrView(state: .exhale, x: descriptionView.center.x + descriptionView.center.x / 2))
    }
    
    func createDesrView(state: BreathDescriptionView.State, duration: Int, x: CGFloat) -> UIView {
        let view = BreathDescriptionView(frame: CGRect(x: x, y: 0, width: 36, height: 75))
        view.set(state: state, duration: duration)
        return view
    }
    
    func makeDescriptionView() {
        descriptionView.subviews.forEach({$0.removeFromSuperview()})
        for obj in model.actionsArr {
            descriptionView.addSubview(createDesrView(state: obj.state, duration: obj.duration, x: descriptionView.frame.width * obj.xPositionOnDescription))
        }
    }
}

extension BreathInfoView: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return data.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: BreathInfoCollectionCell.self, indexPath: indexPath)
        cell.set(title: data[indexPath.row].name.localized, state: selectedIndex == indexPath.row ? .selected : .unSelected)
        return cell
    }
}

extension BreathInfoView: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if selectedIndex == indexPath.row {return}
        selectedIndex = indexPath.row
        collectionView.reloadData()
        model = data[indexPath.row]
        makeDescriptionView()
        delegate?.changedBreath(model: model)
    }
}
