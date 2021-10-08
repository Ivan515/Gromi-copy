//
//  AnalyticsManager.swift
//  Gromi
//
//  Created by Ivan Apet on 3.08.21.
//

import UIKit
import Amplitude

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
#if PRODUCTION
        amplitude.logEvent(name, withEventProperties: properties)
#endif
#if TESTFLIGHT
        amplitude.logEvent("\(name)TF", withEventProperties: properties)
#endif
    }
}
