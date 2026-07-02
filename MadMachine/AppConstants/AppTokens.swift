//
//  AppTokens.swift
//  MadMachine
//
//  Created by Sadath S on 02/07/26.
//

import Foundation

enum AppTokenSizes {
    
    case small
    case medium
    case large
    case xLarge
    case xxLarge
    case xxxLarge
    case customSize(CGFloat)
    
    var fontSize: CGFloat {
        switch self {
        case .small:
            return 8.0
        case .medium:
            return 10.0
        case .large:
            return 12.0
        case .xLarge:
            return 14.0
        case .xxLarge:
            return 16.0
        case .xxxLarge:
            return 18.0
        case let .customSize(customSize):
            return customSize
        }
    }
}
