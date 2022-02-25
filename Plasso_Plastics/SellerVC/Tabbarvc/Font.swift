////
////  Font.swift
////  Plasso_Plastics
////
////  Created by Pawan Kumar on 04/10/21.
////
//
//import Foundation
//
//extension Float {
//    
//    var toInt:Int? {
//        return Int(self)
//    }
//    
//    var toDouble:Double? {
//        return Double(self)
//    }
//    
//    var toString:String {
//        return "\(self)"
////    }
//    
//}
//
//   extension UIFont {
//    
//        public enum Axiforma: String {
//        case regular = "Regular"
//        case italic = "Italic"
//        case bold = "Bold"
//        case boldItalic = "BoldItalic"
//        case black = "Black"
//        case blackItalic = "BlackItalic"
//        case light = "Light"
//        case lightItalic = "LightItalic"
//        case medium = "Medium"
//        case mediumItalic = "MediumItalic"
//        case thin = "Thin"
//        case thinItalic = "ThinItalic"
//        
//    }
//    
//    public enum ProductSansSize: CGFloat {
//        
//        case five = 5
//        case nine = 9
//        case oneZero = 10
//        case oneOne = 11
//        case oneTwo = 12
//        case oneThree = 13
//        case oneFour = 14
//        case oneFive = 15
//        case oneSix = 16
//        case oneSeven = 17
//        case oneEight = 18
//        case oneNine = 19
//        case twoThree = 23
//        case twoFour = 24
//        case twoFive = 25
//        case twoOne = 21
//        case threeTwo = 32
//        case fourFive = 45
//        case fiveNine = 59
//        
//    }
//
//    
//    static func ProductSans(_ type: ProductSansType = .regular, size: ProductSansSize) -> UIFont {
//        return UIFont(
//            name: "ProductSans-\(type.rawValue)",
//            size: size.rawValue) ?? UIFont.systemFont(ofSize: size.rawValue
//            )
//    }
//   }
//
