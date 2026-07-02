//
//  AppFonts.swift
//  MadMachine
//
//  Created by Sadath S on 02/07/26.
//

import Foundation


enum AppFonts: CaseIterable {
    
    case poppinsRegular
    case poppinsMedium
    case poppinsSemiBold
    case poppinsBold
    case poppinsLight
    
    var fontName: String {
        switch self {
        case .poppinsRegular:
            return "poppins-Regular"
        case .poppinsMedium:
            return "poppins-Medium"
        case .poppinsSemiBold:
            return "poppins-SemiBold"
        case .poppinsBold:
            return "poppins-Bold"
        case .poppinsLight:
            return "poppins-Light"
        }
    }
}
