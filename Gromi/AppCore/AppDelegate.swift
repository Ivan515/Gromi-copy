//
//  AppDelegate.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit
import RealmSwift

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        configure()
//        window?.layer.speed = 0.1
//        application.windows.first?.layer.speed = 0.1
        return true
    }

}


extension AppDelegate {
    func configure() {
        configureRealm()
        configureNavigation()
        configureTab()
        configureViewControllers()
        configureReader()
    }
    
    func configureReader() {
        if UserDefaults.standard.get(key: .selectedVoiceId) == nil {
            UserDefaults.standard.save(value: "ru1", key: .selectedVoiceId)
        }
    }
    
    func configureViewControllers() {
        window = UIWindow(frame: UIScreen.main.bounds)
        
        let mainVC = MainViewController.loadFromNib()
        let mainVCNavig = UINavigationController(rootViewController: mainVC)
        mainVC.tabBarItem = tabItemBuilder(icon: R.image.mainIc(), selectedIcon: R.image.mainIcFull())
        
        let statisticsVC = StatisticsViewController.loadFromNib()
        let progressNavig = UINavigationController(rootViewController: statisticsVC)
        statisticsVC.tabBarItem = tabItemBuilder(title: "Progress".localized, icon: R.image.progressIc(), selectedIcon: R.image.progressIcFull())
        
        let profileVC = ProfileViewController.loadFromNib()
        let profileNavig = UINavigationController(rootViewController: profileVC)
        profileVC.tabBarItem = tabItemBuilder(title: "Profile".localized, icon: R.image.profileIc(), selectedIcon: R.image.profileIcFull())
        

        let tabBarVC = MainTabBarController()
        tabBarVC.viewControllers = [mainVCNavig, progressNavig, profileNavig]
        tabBarVC.selectedIndex = 0
        tabBarVC.tabBar.tintColor = .selectedTabBarColor
        tabBarVC.tabBar.unselectedItemTintColor = .unSelectedTabColor
                

        window?.makeKeyAndVisible()
        window?.rootViewController = tabBarVC
    }
    
    func tabItemBuilder(title: String? = nil, icon: UIImage?, selectedIcon: UIImage?) -> UITabBarItem {
        let item = UITabBarItem(title: title, image: icon, selectedImage: selectedIcon)
        return item
    }
    
    func configureNavigation() {
        UIBarButtonItem.appearance().setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.clear], for: .normal)
        UIBarButtonItem.appearance().setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.clear], for: .selected)
        UIBarButtonItem.appearance().setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.clear], for: .highlighted)
        UINavigationBar.appearance().tintColor = .black
        
        let font = UIFont.systemFont(ofSize: 24, weight: .bold)
        UINavigationBar.appearance().titleTextAttributes = [NSAttributedString.Key.font : font,
                                                            NSAttributedString.Key.foregroundColor : UIColor.titleTextColor]
        UINavigationBar.appearance().shadowImage = UIImage()
        UINavigationBar.appearance().setBackgroundImage(UIImage(), for: .default)
    }
    
    func configureTab() {
        UITabBarItem.appearance().setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.unSelectedTabColor,
                                                          NSAttributedString.Key.font: UIFont.systemFont(ofSize: 11, weight: .semibold)], for: .normal)

        UITabBarItem.appearance().setTitleTextAttributes([NSAttributedString.Key.foregroundColor:UIColor.selectedTabBarColor], for: .selected)
    }
    
    func configureRealm() {
        let config = Realm.Configuration(schemaVersion: UInt64(REALM_SCHEME_NUMBER), migrationBlock: { migration, oldSchemaVersion in
            if oldSchemaVersion < REALM_SCHEME_NUMBER {
                
            }
        })
        Realm.Configuration.defaultConfiguration = config
    }

}
