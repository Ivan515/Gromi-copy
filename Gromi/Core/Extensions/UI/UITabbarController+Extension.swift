//
//  UITabbarController+Extension.swift
//  Gromi
//
//  Created by Ivan Apet on 25.02.21.
//

import UIKit

extension UITabBarController {
    var isTabBarHidden: Bool {
        return !tabBar.frame.intersects(view.frame)
    }
    
    func setTabBar(hidden: Bool) {
        guard isTabBarHidden != hidden else { return }
        let mainTabController = self as? MainTabBarController
        if mainTabController?.customTabBarView.isHidden == hidden {return}
        mainTabController?.customTabBarView.isHidden = hidden
        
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
    
    func localizeTabBar() {
        tabBar.items![0].title = "Main".localized
        tabBar.items![1].title = "Progress".localized
        tabBar.items![2].title = "Profile".localized
    }
}


extension UIDevice {
    var hasNotch: Bool {
        let bottom = UIApplication.shared.keyWindow?.safeAreaInsets.bottom ?? 0
        return bottom > 0
    }
}
