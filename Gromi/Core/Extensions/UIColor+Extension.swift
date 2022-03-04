//
//  UIColor+Extension.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

extension UIColor {
    static let mainColor = #colorLiteral(red: 0.8945734501, green: 0.9379503727, blue: 0.9808972478, alpha: 1)
    static let mainTabBarColor = #colorLiteral(red: 0.8904774785, green: 0.934215486, blue: 0.9682864547, alpha: 1)
    static let darkShadowColor = UIColor().hex("8A9BBD")
    static let selectedTabBarColor = #colorLiteral(red: 0.1235336438, green: 0.1913871765, blue: 0.30323717, alpha: 1)
    static let unSelectedTabColor = #colorLiteral(red: 0.4638357162, green: 0.5419210792, blue: 0.6547273993, alpha: 1)
    
    static let affirmationsColor = #colorLiteral(red: 0.9172858596, green: 0.3729098439, blue: 0, alpha: 1)
    static let breathColor = #colorLiteral(red: 0, green: 0.4134434462, blue: 0.9060568213, alpha: 1)
    
    static let textMainColor = #colorLiteral(red: 0.4650049806, green: 0.5415430069, blue: 0.6530135274, alpha: 1)
    static let buttonOrange = #colorLiteral(red: 1, green: 0.4198926687, blue: 0, alpha: 1)
    static let titleTextColor = #colorLiteral(red: 0.1245335713, green: 0.1916998625, blue: 0.3026596904, alpha: 1)
    
    static let darkTextColor = #colorLiteral(red: 0.234580487, green: 0.282664597, blue: 0.3469008803, alpha: 1)
    
    static let activeBtnColor = #colorLiteral(red: 0, green: 0.7987864017, blue: 0.2793552876, alpha: 1)
    static let disabledColor = UIColor().hex("7987A2").withAlphaComponent(0.45)
    
    static let btnTextMainColor = #colorLiteral(red: 0, green: 0.4710169435, blue: 1, alpha: 1)
    
    static let mainBlue = UIColor("007AFF")
}


extension UIColor {
    func hex(_ hex:String) -> UIColor {
        var cString:String = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        
        if (cString.hasPrefix("#")) {
            cString.remove(at: cString.startIndex)
        }
        
        if ((cString.count) != 6) {
            return UIColor.gray
        }
        
        var rgbValue:UInt64 = 0
        Scanner(string: cString).scanHexInt64(&rgbValue)
        
        return UIColor(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: CGFloat(1.0)
        )
    }
    
    convenience init(_ hex:String) {
        var cString:String = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        
        if (cString.hasPrefix("#")) {
            cString.remove(at: cString.startIndex)
        }
        
        if ((cString.count) != 6) {
            self.init()
            return
        }
        
        var rgbValue:UInt64 = 0
        Scanner(string: cString).scanHexInt64(&rgbValue)
        
        self.init(red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
                  green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
                  blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
                  alpha: CGFloat(1.0))
        
    }
}
