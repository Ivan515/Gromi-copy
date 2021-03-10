//
//  BreathInfoView.swift
//  Gromi
//
//  Created by Ivan Apet on 9.03.21.
//

import UIKit

class BreathInfoView: BaseNibView {

    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var descriptionView: UIView!
    @IBOutlet weak var descriptionLineView: UIView!
    
    private var selectedIndex = 0
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    override func draw(_ rect: CGRect) {
        configureDescription()
    }
    
    @IBAction func playAction(_ sender: Any) {
        print("play")
    }

}

extension BreathInfoView {
    func configure() {
        mainView.backgroundColor = .mainColor
        mainView.makeSmallShadowOnTop(shadowColor: UIColor.white.withAlphaComponent(0.66))
        
        configureCollection()
        collectionView.register(cellClass: BreathInfoCollectionCell.self)
        collectionView.delegate = self
        collectionView.dataSource = self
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
        descriptionView.backgroundColor = .mainColor
        descriptionView.addSubview(createDesrView(state: .inhale, x: descriptionView.center.x / 2))
        descriptionView.addSubview(createDesrView(state: .exhale, x: descriptionView.center.x + descriptionView.center.x / 2))
    }
    
    func createDesrView(state: BreathDescriptionView.State, x: CGFloat) -> UIView {
        let view = BreathDescriptionView(frame: CGRect(x: x, y: 0, width: 36, height: 75))
        view.set(state: state)
        let xPoint = x == 0 ? -2 : x - view.frame.width
        view.frame.origin = CGPoint(x: xPoint, y: 0)

        return view
    }
}

extension BreathInfoView: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 5
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: BreathInfoCollectionCell.self, indexPath: indexPath)
        cell.set(title: "Баланс", state: selectedIndex == indexPath.row ? .selected : .unSelected)
        return cell
    }
}

extension BreathInfoView: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if selectedIndex == indexPath.row {return}
        selectedIndex = indexPath.row
        collectionView.reloadData()
    }
}
