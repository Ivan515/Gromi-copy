//
//  AppDelegate.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        configure()
        return true
    }

}


extension AppDelegate {
    func configure() {
        configureViewControllers()
    }
    
    func configureViewControllers() {
        window = UIWindow(frame: UIScreen.main.bounds)
        
        let mainVC = MainViewController.loadFromNib()
        let mainVCNavig = UINavigationController(rootViewController: mainVC)
        mainVC.tabBarItem = tabItemBuilder(title: "Main", icon: UIImage())
        
        let tabBarVC = UITabBarController()
        tabBarVC.viewControllers = [mainVCNavig]
        
        window?.makeKeyAndVisible()
        window?.rootViewController = tabBarVC
    }
    
    func tabItemBuilder(title: String, icon: UIImage? ) -> UITabBarItem {
        let item = UITabBarItem(title: title, image: icon, selectedImage: icon)
        return item
    }
}
