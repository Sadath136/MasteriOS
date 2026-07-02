//
//  CustomModiers.swift
//  MadMachine
//
//  Created by Sadath S on 02/07/26.
//

import SwiftUI

/// Typography Modifier
struct Typography: ViewModifier {
    
    var fontName: AppFonts
    var fontSize: AppTokenSizes
    
    init(fontName: AppFonts, fontSize: AppTokenSizes) {
        self.fontName = fontName
        self.fontSize = fontSize
    }
    
    func body(content: Content) -> some View {
        content
            .font(.custom("\(fontName.fontName)", size: fontSize.fontSize))
    }
}

/// For Custom Font and size
extension View {
    func typography(_ fontName: AppFonts, fontSize: AppTokenSizes) -> some View {
        modifier(Typography(fontName: fontName, fontSize: fontSize))
    }
}
