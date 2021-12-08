//
//  AnalyticsManager.swift
//  Gromi
//
//  Created by Ivan Apet on 3.08.21.
//

import UIKit
import Amplitude
import Firebase
import FirebaseAnalytics

class AnalyticsManager {
    
    static var shared: AnalyticsManager = {
        let instance = AnalyticsManager()
        return instance
    }()
    
    private init() {}
    
    private let amplitude = Amplitude.instance()
}

extension AnalyticsManager {
    func logEvent(name: String, properties: [AnyHashable : Any]?) {
        let p = properties as! [String : Any]
#if PRODUCTION
        amplitude.logEvent(name, withEventProperties: properties)
        Analytics.logEvent(name, parameters: p)
#endif
#if TESTFLIGHT
        amplitude.logEvent("\(name)TF", withEventProperties: properties)
        Analytics.logEvent("\(name)TF", parameters: p)
#endif
    }
}
