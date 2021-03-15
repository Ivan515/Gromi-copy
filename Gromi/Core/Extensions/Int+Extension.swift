//
//  Int+Extension.swift
//  Gromi
//
//  Created by Ivan Apet on 12.03.21.
//

import Foundation

extension Int {
    func secondsToMinutesSeconds() -> (String, String) {
        let mins = ((self % 3600) / 60)
        let sMins = mins > 10 ? "\(mins)" : "0\(mins)"
        
        let sec = (self % 3600) % 60
        let sSec = sec > 10 ? "\(sec)" : "0\(sec)"
        
        return (sMins, sSec)
    }
}

