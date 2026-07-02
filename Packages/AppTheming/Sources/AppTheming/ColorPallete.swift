//
//  File.swift
//  AppTheming
//
//  Created by Sadath S on 02/07/26.
//

import Foundation


/// Struct Used for App Colors
public struct ColorPalette {
    public let primaryColor: String
    public let secondaryColor: String
    public let neutralColor: String
    public let errorColor: String
    
    public init(primaryColor: String, secondaryColor: String, neutralColor: String, errorColor: String) {
        self.primaryColor = primaryColor
        self.secondaryColor = secondaryColor
        self.neutralColor = neutralColor
        self.errorColor = errorColor
    }
}
