// The Swift Programming Language
// https://docs.swift.org/swift-book

//
//  AppColors.swift
//  MadMachine
//
//  Created by Sadath S on 02/07/26.
//

import Foundation
import SwiftUI
import Combine


/// Protocol used for N Apps
public protocol AppColorTheming {
    var appColors: ColorPalette {get set}
}

/// Single Centratlized Manager to change AppThemes and AppColors
@MainActor
final public class AppThemeManager: ObservableObject {
    
    var themeFactory: ThemeManufactureur
    
    @Published public var app: Apps = .snacc
    @Published public var appTheme: AppTheme = .light
    
    public static let shared = AppThemeManager()
    
    private init(themeFactory: ThemeManufactureur = ThemeFactory()) {
        self.themeFactory = themeFactory
    }
    
    /// Used to get current App
    public var currentApp: Apps {
        return app
    }
    
    /// Used to get current Theming Object
    public var currentTheme: AppColorTheming {
        themeFactory.makeThingObject(for: app)
    }
    
    /// Used to get current App Colors
    public var currentAppColors: ColorPalette {
        return currentTheme.appColors
    }
}
