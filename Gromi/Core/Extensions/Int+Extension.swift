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
        let sMins = mins > 9 ? "\(mins)" : "0\(mins)"
        
        let sec = (self % 3600) % 60
        let sSec = sec > 9 ? "\(sec)" : "0\(sec)"
        
        return (sMins, sSec)
    }
    
    func secodndsToHHMM() -> String {
        let values = self.convertToMinSec()
        return "HH:mm".localized(arguments: ["\(values.0)", "\(values.1)"])
    }
    
    func convertSecondsForStatistic() -> String {
        let values = self.convertToMinSec()
        if values.seconds == 0, values.minutes == 0 {
            return "MM".localized(arguments: ["0"])
        }
        if values.hours == 0 {
            return "MM:ss".localized(arguments: ["\(values.minutes)", "\(values.seconds)"])
        }
        return "HH:mm".localized(arguments: ["\(values.hours)", "\(values.minutes)"])
    }
    
    func secondsToINTMinutesSeconds() -> (Int, Int) {
        let mins = ((self % 3600) / 60)        
        let sec = (self % 3600) % 60
        return (mins, sec)
    }
    
    func convertToMinSec() -> (hours: Int, minutes: Int, seconds: Int) {
        return (self / 3600, (self % 3600) / 60, (self % 3600) % 60)
    }
    
    func convertMinsTo() -> (hours: Int, minutes: Int) {
        return (self / 60, (self % 60) % 60)
    }
    
    func convertMinsToDaysHours() -> (days: Int, hours: Int) {
        return ((self / 60) / 24, (self / 60) % 24)//, (self % 60) % 60)
    }
}

