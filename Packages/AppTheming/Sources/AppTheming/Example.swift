//
//  File.swift
//  AppTheming
//
//  Created by Sadath S on 02/07/26.
//

import Foundation

/// Example 1
public struct Snacc: AppColorTheming {
    public var appColors: ColorPalette
    
    public init(_ appColors: ColorPalette) {
        self.appColors = appColors
    }
}

/// Example 2
public struct Swiggy: AppColorTheming {
    public var appColors: ColorPalette
    
    public init(_ appColors: ColorPalette) {
        self.appColors = appColors
    }
}

