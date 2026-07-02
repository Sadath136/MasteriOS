//
//  ThemeManufacturers.swift
//  AppTheming
//
//  Created by Sadath S on 03/07/26.
//

import Foundation


/// Protocol to create themeAppColors
public protocol ThemeManufactureur {
    func makeThingObject(for app: Apps) -> AppColorTheming
}

/// Class which creates themApp Colors
public class ThemeFactory: ThemeManufactureur {
    public func makeThingObject(for app: Apps) -> any AppColorTheming {
        switch app {
        case .snacc:
            return Snacc(
                .init(primaryColor: "Primary",
                      secondaryColor: "Secoundary",
                      neutralColor: "Yellow",
                      errorColor: "Green")
            )
        case .swiggy:
            return Swiggy(
                .init(primaryColor: "Secoundary",
                      secondaryColor: "Blue",
                      neutralColor: "Yellow",
                      errorColor: "Green")
            )
        }
    }
}
