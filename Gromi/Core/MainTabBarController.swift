//
//  MainTabBarController.swift
//  Gromi
//
//  Created by Ivan Apet on 12.02.21.
//

import UIKit

class MainTabBarController: UITabBarController, UITabBarControllerDelegate {

    let customTabBarView: UIView = {

        let view = UIView(frame: .zero)

        view.backgroundColor = .mainTabBarColor
        view.layer.cornerRadius = 20
        view.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        view.clipsToBounds = true

        view.layer.masksToBounds = false
        view.layer.shadowColor = UIColor.white.withAlphaComponent(0.9).cgColor
        view.layer.shadowOffset = .zero//CGSize(width: 0, height: -8.0)
        view.layer.shadowOpacity = 1
        view.layer.shadowRadius = 10.0

        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.white.cgColor

        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        delegate = self
        addCustomTabBarView()
        hideTabBarBorder()
    }


    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        customTabBarView.frame = tabBar.frame
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        var newSafeArea = UIEdgeInsets()

        newSafeArea.bottom += customTabBarView.bounds.size.height
//        self.children.forEach({$0.additionalSafeAreaInsets = newSafeArea})
    }

    private func addCustomTabBarView() {
        customTabBarView.frame = tabBar.frame
        view.addSubview(customTabBarView)
        view.bringSubviewToFront(self.tabBar)
    }

    func hideTabBarBorder()  {
        let tabBar = self.tabBar
        tabBar.backgroundImage = UIImage.from(color: .clear)
        tabBar.shadowImage = UIImage()
        tabBar.clipsToBounds = true
    }

    func setupTabBar(vcs: [UIViewController]) {
        self.setViewControllers(vcs, animated: false)
        self.viewDidLayoutSubviews()
    }
}


extension MainTabBarController {
    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
        
        guard let fromView = selectedViewController?.view, let toView = viewController.view else {
            return false // Make sure you want this as false
        }
        
        if fromView != toView {
            UIView.transition(from: fromView, to: toView, duration: 0.3, options: [.transitionCrossDissolve], completion: nil)
        }
        
        return true
    }
}
