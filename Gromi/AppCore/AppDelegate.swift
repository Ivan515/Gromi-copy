//
//  AppDelegate.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit
import RealmSwift
import UserNotifications
import Amplitude
import Firebase
import AppsFlyerLib
import FBSDKCoreKit
import Appodeal
import SwiftyStoreKit
import AppTrackingTransparency


@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    
    let notificationCenter = UNUserNotificationCenter.current()
    
    var remoteConfig: RemoteConfig!
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        Thread.sleep(forTimeInterval: 1.0)
//        UserDefaults.standard.save(value: false, key: .premium)
        #if DEVELOP
        IS_Production = false
        UserDefaults.standard.save(value: 1000, key: .seedsCount)
        #else
        IS_Production = true
        #endif
        
        #if TESTFLIGHT
        AppsFlyerLib.shared().isDebug = true
//        UserDefaults.standard.save(value: 1000, key: .seedsCount)
        #endif
        
        FirebaseApp.configure()
        remoteConfig = RemoteConfig.remoteConfig()
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 0
        remoteConfig.configSettings = settings
        
        configure()
        
        
        AppsFlyerLib.shared().appsFlyerDevKey = "xiKef8kL4oNVbuctccme6e"//"ybYXhKKScSbsKWpE7vyhXT"//"xiKef8kL4oNVbuctccme6e"
        AppsFlyerLib.shared().appleAppID = "1561743713"
        AppsFlyerLib.shared().waitForATTUserAuthorization(timeoutInterval: 5)
        
        ApplicationDelegate.shared.application(application, didFinishLaunchingWithOptions: launchOptions)
        
        Appodeal.initialize(withApiKey: "469ce8c19e3ec1fe43f20d7ac5815134b220f5bdb5d5b625", types: [.rewardedVideo], hasConsent: true)
//        Appodeal.initialize(withApiKey: "469ce8c19e3ec1fe43f20d7ac5815134b220f5bdb5d5b625", types: [.rewardedVideo], hasConsent: consent)
//        Appodeal.setTestingEnabled(true)
        Appodeal.setLogLevel(.off)
        Appodeal.isAutocacheEnabled(.rewardedVideo)
        Appodeal.setAutocache(true, types: .rewardedVideo)
        Appodeal.cacheAd(.rewardedVideo)
//        fetchConfig()
        //замедление анимаций
//        window?.layer.speed = 0.1
//        application.windows.first?.layer.speed = 0.1
        
        SwiftyStoreKit.completeTransactions(atomically: true) { purchases in
            for purchase in purchases {
                switch purchase.transaction.transactionState {
                case .purchased, .restored:
                    if purchase.needsFinishTransaction {
                        // Deliver content from server, then:
                        SwiftyStoreKit.finishTransaction(purchase.transaction)
                    }
                    // Unlock content
                case .failed, .purchasing, .deferred:
                    break // do nothing
                }
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            if #available(iOS 15.0, *) {
                ATTrackingManager.requestTrackingAuthorization(completionHandler: { status in
                    print(status)
                    AppsFlyerLib.shared().start()
                })
            }
        }
      
        return true
    }
    
    func application(_ application: UIApplication, open url: URL, sourceApplication: String?, annotation: Any) -> Bool {
        ApplicationDelegate.shared.application(application, open: url, sourceApplication: sourceApplication, annotation: annotation)
    }
    
    
    func fetchConfig() {
        remoteConfig.fetch { (status, error) -> Void in
            if status == .success {
                print("Config fetched!")
                self.remoteConfig.activate { changed, error in
                    
                }
            } else {
                print("Config not fetched")
                print("Error: \(error?.localizedDescription ?? "No error available.")")
            }
            NotificationCenter.default.post(name: .remoteConfigUpdate, object: nil)
        }
        
    }
    
    func applicationWillTerminate(_ application: UIApplication) {
        configureTreeReminder()
        UserDefaults.standard.save(value: Date(), key: .closeDate)
    }
    
    func applicationDidEnterBackground(_ application: UIApplication) {
        configureTreeReminder()
        checkNotifications()
        UserDefaults.standard.save(value: Date(), key: .closeDate)
    }
    
    func applicationDidBecomeActive(_ application: UIApplication) {
        AppsFlyerLib.shared().start()
        appBecomeActive()
    }

    func applicationWillResignActive(_ application: UIApplication) {
        print()
    }
    
    func validateSubscription() {
        if SwiftyStoreKit.localReceiptData == nil {
            return
        }
        
        var appleValidator: AppleReceiptValidator!
#if DEBUG
        appleValidator = AppleReceiptValidator(service: .sandbox, sharedSecret: "687343842f7d447999b8512ff6266f0d")
#else
        appleValidator = AppleReceiptValidator(service: .production, sharedSecret: "687343842f7d447999b8512ff6266f0d")
#endif
        SwiftyStoreKit.verifyReceipt(using: appleValidator) { result in
            switch result {
            case .success(let receipt):
                let productId = "subsccription.week"
                // Verify the purchase of a Subscription
                let purchaseResult = SwiftyStoreKit.verifySubscription(
                    ofType: .autoRenewable, // or .nonRenewing (see below)
                    productId: productId,
                    inReceipt: receipt)
                switch purchaseResult {
                case .purchased(let expiryDate, let items):
                    UserDefaults.standard.save(value: true, key: .premium)
                    print("\(productId) is valid until \(expiryDate)\n\(items)\n")
                case .expired(let expiryDate, let items):
                    UserDefaults.standard.save(value: false, key: .premium)
                    print("\(productId) is expired since \(expiryDate)\n\(items)\n")
                case .notPurchased:
                    UserDefaults.standard.save(value: false, key: .premium)
                    print("The user has never purchased \(productId)")
                }
            case .error(let error):
                print("Receipt verification failed: \(error)")
            }
            self.reloadMain()
        }
    }
    
}

extension AppDelegate {
    func appBecomeActive() {
        validateSubscription()
//        reloadMain() // переехал в подписку
        reloadProfile()
        checkDate() // дни подряд. Так как прилага редко выгружается
        palmOfferTimeConfig()
    }
    
    func palmOfferTimeConfig() {
        if let d = UserDefaults.standard.get(key: .closeDate) as? Date {
            let dif = d.fullDistance(from: Date(), resultIn: .minute) ?? 0
            
            let curVal = UserDefaults.standard.get(key: .palmOfferMinutes) as? Int ?? 0
            if curVal - dif > 0 {
                UserDefaults.standard.save(value: curVal - dif, key: .palmOfferMinutes)
                NotificationCenter.default.post(name: .updateOfferTime, object: nil)
            }
            
        }
    }
    
    func reloadProfile() {
        guard let profileVc = UIApplication.topViewController() as? ProfileViewController else {return}
        profileVc.reload()
    }
//
    func reloadMain() {
//        guard let mainVC = UIApplication.topViewController() as? MainViewController else {return}
//        mainVC.reload()
//              let table = mainVC.tableView else {return}
//        table.customReload([0,0])
//        table.reloadData()
    }
    
    func checkDate() {
        var lastDate: Date?
        var needUpdate = false
        if let d = UserDefaults.standard.get(key: .lastTaskDateForCounting) as? Date {
            lastDate = d
            needUpdate = true
        } else if let d = UserDefaults.standard.get(key: .lastResetTaskDate) as? Date {
            lastDate = d
//            resetRecord()
//            return
        }
        guard let lastDate = lastDate else {
            resetRecord()
            return
        }
        let difHour = lastDate.fullDistance(from: Date(), resultIn: .hour) ?? 0
        if difHour > 24 {
            UserDefaults.standard.save(value: 0, key: .seedsInDay)
        }
        if difHour < 48 {  // меньше 2 суток
            if needUpdate {
                let calendar = Calendar.current
                let a = calendar.component(.day, from: Date())
                let b = calendar.component(.day, from: lastDate)
                if a != b { // число изменилось с послднего задания
                    updateInRawCount()
                }
                return
            } else {
                return
            }
        }
        // прошло больше 2 суток
        UserDefaults.standard.save(value: 1, key: .currentDayNumber)
        UserDefaults.standard.remove(key: .lastResetTaskDate)
        NotificationCenter.default.post(name: .updateTracker, object: nil)
    }

    func updateInRawCount() {
        var currentDayNumber = UserDefaults.standard.get(key: .currentDayNumber) as? Int ?? 0
        var recordDayNumber = UserDefaults.standard.get(key: .recordDayNumber) as? Int ?? 1
        if recordDayNumber == currentDayNumber {
            recordDayNumber += 1
        }
        currentDayNumber += 1
        UserDefaults.standard.save(value: currentDayNumber, key: .currentDayNumber)
        UserDefaults.standard.save(value: recordDayNumber, key: .recordDayNumber)
        // удаляем дату, когда каутеры увеличились, а задание не выполнялось. Что бы в след раз каунтеры не увеличивались без задания
        UserDefaults.standard.remove(key: .lastTaskDateForCounting)
        UserDefaults.standard.save(value: Date(), key: .lastResetTaskDate)
        
        NotificationCenter.default.post(name: .updateTracker, object: nil)
    }
    
    func resetRecord() {
        UserDefaults.standard.save(value: 1, key: .currentDayNumber)
        UserDefaults.standard.remove(key: .lastTaskDateForCounting)
        UserDefaults.standard.save(value: 0, key: .seedsInDay)
        NotificationCenter.default.post(name: .updateTracker, object: nil)
    }
}


extension AppDelegate {
    func configure() {
        configureRealm()
//        configureLocalNotifications()
        configureLimitedPalmOfferTime()
        configureLanguage()
        configureNavigation()
        configureTab()
        configureViewControllers()
        configureReader()
        configureAnalytics()
        fetchConfig()
        getProductsFromStore()
        
        
        
        UserDefaults.standard.save(value: true, key: .needToUseRemoteConfing)
        
        if UserDefaults.standard.get(key: .fistLaunch) == nil {
            UserDefaults.standard.save(value: false, key: .fistLaunch)
            
            AnalyticsManager.shared.logEvent(name: "Launch first time", properties: ["Open": 1]) //Analytycs#
        }
        
        DatabaseManager.shared.updateLocalProfile()
        
//        SwiftyStoreKit.completeTransactions(atomically: true) { purchases in
//                for purchase in purchases {
//                    switch purchase.transaction.transactionState {
//                    case .purchased, .restored:
//                        if purchase.needsFinishTransaction {
//                            // Deliver content from server, then:
//                            SwiftyStoreKit.finishTransaction(purchase.transaction)
//                        }
//                        // Unlock content
//                    case .failed, .purchasing, .deferred:
//                        break // do nothing
//                    }
//                }
//            }
    }
    
    func getProductsFromStore() {
        IAPManager.shared.getSaveAllPRoducts()
    }
    
    func configureLimitedPalmOfferTime() {
        if let _ = UserDefaults.standard.get(key: .palmOfferMinutes) as? Int {
//            palmOfferTimeConfig()
            return
        }
        UserDefaults.standard.save(value: PALM_OFFER_TIME, key: .palmOfferMinutes)
        
    }
    
    func configureAnalytics() {
        Amplitude.instance().trackingSessionEvents = true
//        Amplitude.instance().initializeApiKey("f94716678961bf9dc2cfb48ba4b36214")
        Amplitude.instance().initializeApiKey("197ea909eacc473ce427d2daea41b60b")
        Amplitude.instance().logEvent("test", withEventProperties: ["param": 1])
//        Amplitude.instance().setUserId("userId")
//        Amplitude.instance().logEvent("app_start")
    }
    
    func configureLanguage() {
        let langStr = Locale.current.languageCode

        if let _  = UserDefaults.standard.get(key: .appLanguage) {return}
        if langStr == "ru" || langStr == "en" {
            UserDefaults.standard.save(value: langStr, key: .appLanguage)
            return
        }
        UserDefaults.standard.save(value: "en", key: .appLanguage)
    }
    
    func configureLocalNotifications(type: PushType, date: Date, repeats: Bool, title: String, text: String) {
        UNUserNotificationCenter.current().getNotificationSettings { (settings) in
            if settings.authorizationStatus == UNAuthorizationStatus.authorized {
                self.planNotifiaction(type: type, date: date, repeats: repeats, title: title, text: text)
                return
            }
            if self.notificationCenter.delegate != nil {return}
            self.requestAuthForLocalNotifications { isAllow in
                if isAllow {
                    self.planNotifiaction(type: type, date: date, repeats: repeats, title: title, text: text)
                }
            }
        }
    }
    
    
    
    func requestAuthForLocalNotifications(completion: @escaping (_ isAllow: Bool) ->()) {
         notificationCenter.delegate = self
         let options: UNAuthorizationOptions = [.alert, .sound, .badge]
         notificationCenter.requestAuthorization(options: options) { (didAllow, error) in
            print("User allow notification = \(didAllow)")
            AnalyticsManager.shared.logEvent(name: "Notification", properties: ["Allow": didAllow]) //Analytycs#
//            if didAllow {
//                self.configureLocalNotifications()
//            }
            completion(didAllow)
         }
    }
    
    func scheduleLocalNotification() {
      UNUserNotificationCenter.current().getNotificationSettings { (settings) in
          if settings.authorizationStatus == UNAuthorizationStatus.authorized {
            
          }
      }
    }
    
    func configureReader() {
        let langStr = Locale.current.languageCode ?? ""

        if let _  = UserDefaults.standard.get(key: .selectedVoiceId) {return}
        if langStr == "ru" || langStr == "en" {
            UserDefaults.standard.save(value: "\(langStr)2", key: .selectedVoiceId)
            return
        }
        UserDefaults.standard.save(value: "en1", key: .selectedVoiceId)
    }
    
    func configureViewControllers() {
        window = UIWindow(frame: UIScreen.main.bounds)
        
        let mainVC = MainViewController.loadFromNib()
        let mainVCNavig = UINavigationController(rootViewController: mainVC)
        mainVC.tabBarItem = tabItemBuilder(icon: R.image.mainIc(), selectedIcon: R.image.mainIcFull())
        
        let statisticsVC = StatisticsViewController.loadFromNib()
        statisticsVC.addNotification()
        let progressNavig = UINavigationController(rootViewController: statisticsVC)
        statisticsVC.tabBarItem = tabItemBuilder(title: "Progress".localized, icon: R.image.progressIc(), selectedIcon: R.image.progressIcFull())
        
        let profileVC = ProfileViewController.loadFromNib()
        let profileNavig = UINavigationController(rootViewController: profileVC)
        profileVC.tabBarItem = tabItemBuilder(title: "Profile".localized, icon: R.image.profileIc(), selectedIcon: R.image.profileIcFull())
        

        let tabBarVC = MainTabBarController()
        tabBarVC.viewControllers = [mainVCNavig, progressNavig, profileNavig]
//        tabBarVC.viewControllers = [mainVCNavig, profileNavig]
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
    
    func configureTreeReminder() {
//        guard let date = Calendar.current.date(byAdding: .minute, value: PUSH_TREE_REMINDER_TIMELAG, to: Date()) else {return}
//        planNotifiaction(type: .treeReminders, date: date, repeats: false)
    }
}

// MARK: -
// MARK: - про пуши

extension AppDelegate {
    func planNotifiaction(type: PushType, date: Date, repeats: Bool, title: String, text: String) {
        if notificationCenter.delegate == nil {
            notificationCenter.delegate = self
        }
        var dateInfo = Calendar.current.dateComponents([.day, .hour, .minute], from: date)
        if repeats {
            dateInfo = Calendar.current.dateComponents([.hour, .minute], from: date)
        }
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateInfo, repeats: repeats)
        
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = text
        content.sound = UNNotificationSound.default
        content.badge = 1
        
        
        let request = UNNotificationRequest(identifier: type.id, content: content, trigger: trigger)

        notificationCenter.add(request) { (error) in
           if error != nil {
              print("error in notification!")
           }
        }
    }
    
    func removePendingNotification(type: PushType) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [type.id])
    }
    
    func removeAllNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
    
    func checkNotifications() {
        UNUserNotificationCenter.current().getPendingNotificationRequests { notifArr in
            print("\n\n\n*****\nPENDING NOTIFICATIONS\n*****\n\n\n")
            for n in notifArr {
                print(n.identifier)
                print(n.trigger)
            }
        }
    }
    
}


// MARK: -
// MARK: - тап на пуш

extension AppDelegate: UNUserNotificationCenterDelegate {
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        UIApplication.shared.applicationIconBadgeNumber = 0
        let id = response.notification.request.identifier
        if id == "SeedsCollectionId" {
            AnalyticsManager.shared.logEvent(name: "Notification", properties: ["Open": "Profile"]) //Analytycs#
            // здесь не нужна задержка
            if let tab = UIApplication.topViewController()?.tabBarController {
                DispatchQueue.main.async {
                    tab.selectedIndex = 2
                }
                return
            }
            // дальше нужна задержка для анимации закрытия
            if let topNav = UIApplication.topViewController()?.navigationController {
                topNav.popToRootViewController(animated: true)
                openProfile()
                return
            } 
            if let topModalVC = UIApplication.topViewController(), topModalVC.isModal {
                topModalVC.view.window!.rootViewController?.dismiss(animated: false, completion: nil)
                openProfile()
                return
            }
            return
        }
        AnalyticsManager.shared.logEvent(name: "Notification", properties: ["Open": "Main"]) //Analytycs#
        completionHandler()
    }
    
    func openProfile() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            UIApplication.topViewController()?.tabBarController?.selectedIndex = 1
        }
    }
}
