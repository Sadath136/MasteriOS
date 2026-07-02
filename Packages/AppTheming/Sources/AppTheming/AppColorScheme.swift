//
//  SwiftUIView.swift
//  AppTheming
//
//  Created by Sadath S on 02/07/26.
//

import SwiftUI

// Enum usedcto switch light and dark mode
public enum AppTheme {
    case light
    case dark
    
    public var colorScheme: ColorScheme {
        switch self {
        case .light:
            return  .light
        case .dark:
            return  .dark
        }
    }
}

