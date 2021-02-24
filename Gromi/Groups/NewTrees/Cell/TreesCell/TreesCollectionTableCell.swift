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
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }

    override func draw(_ rect: CGRect) {
        if isFirst == false {return}
        shadowView.configureShadow()
        isFirst = false
    }
    
}

extension TreesCollectionTableCell {
    func configure() {
        selectionStyle = .none
        backgroundColor = .mainColor
        shadowView.baseConfig()
        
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
        return 6
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(ofType: TreeCollectionCell.self, indexPath: indexPath)
        cell.set()
        return cell
    }
}

extension TreesCollectionTableCell: UICollectionViewDelegate {
    
}


extension UITabBarController {
    var isTabBarHidden: Bool {
        return !tabBar.frame.intersects(view.frame)
    }
    
    func setTabBar(hidden: Bool) {
        guard isTabBarHidden != hidden else { return }
        
        (self as? MainTabBarController)?.customTabBarView.isHidden = hidden
        
        let offsetY = hidden ? tabBar.frame.height : -tabBar.frame.height
        let endFrame = tabBar.frame.offsetBy(dx: 0, dy: offsetY)
        let cvc: UIViewController? = viewControllers?[selectedIndex]
        var newInsets: UIEdgeInsets?
        if #available(iOS 11.0, *) {
            newInsets = cvc?.additionalSafeAreaInsets
        }
        
        weak var tabBarRef = self.tabBar
        UIView.animate(withDuration: 0.1, animations: {
            
        }, completion: { isFinished in
            var height: CGFloat = 0
            
            height = UIDevice.current.hasNotch ? offsetY + (UIApplication.shared.keyWindow?.safeAreaInsets.bottom ?? 0.0) : offsetY
            
            newInsets?.bottom -= height
            
            cvc?.additionalSafeAreaInsets = newInsets!
            
            if isFinished {
                UIView.animate(withDuration: 0.2, animations: {
                    tabBarRef?.frame = endFrame
                }, completion: nil)
            }
        })
    }
}


extension UIDevice {
    var hasNotch: Bool {
        let bottom = UIApplication.shared.keyWindow?.safeAreaInsets.bottom ?? 0
        return bottom > 0
    }
}
