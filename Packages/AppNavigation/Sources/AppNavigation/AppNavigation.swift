//  NavigationRouter.swift
//
//
//  Created by Sadath S on 07/07/26.
//

import Foundation
import SwiftUI
import Combine

public final class NavigationRouter<
    Route: Hashable,
    Sheet: Identifiable,
    FullScreen: Identifiable
>: ObservableObject {
    @Published public var path = NavigationPath()
    
    // Sheet
    @Published public var sheet: Sheet?
    
    // Full screen
    @Published public var fullScreen: FullScreen?
    
    public init() {}
    
    public func push(_ route: Route) {
        path.append(route)
    }
    
    public func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    public func popToRoot() {
        path.removeLast(path.count)
    }
    
    public func reset() {
        path = NavigationPath()
    }
    
    // MARK: - Sheet
    
    public func presentSheet(_ sheet: Sheet) {
        self.sheet = sheet
    }
    
    public func dismissSheet() {
        self.sheet = nil
    }
    
    // MARK: - Full screen
    
    public func presentFullScreen(_ screen: FullScreen) {
        self.fullScreen = screen
    }
    
    public func dismissFullScreen() {
        self.fullScreen = nil
    }
}
