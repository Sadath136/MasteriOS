//
//  AppLogger.swift
//  MachineCoding
//
//  Created by Sadath S on 10/07/26.
//

import Foundation

public class AppLogger {
    public init() {}
}

//Adopted to Error
extension AppLogger: ErrorLogger {
    public func error(_ errorDetails: LoggerModelReppository) {
        guard errorDetails.message != nil else { return }
        #if DEBUG
        fatalError(errorDetails.message ?? "")
        #endif
    }
}

extension AppLogger : InfoLogger {
    public func info(_ infoDeatils: LoggerModelReppository)  {
        #if DEBUG
        print("\(infoDeatils.message ?? "")")
        #endif
    }
}

//Adopted to Error
extension AppLogger : DebugLogger {
    public func debug(_ debugDetails: LoggerModelReppository)  {
        #if DEBUG
        print("\(debugDetails.message ?? "")")
        #endif
    }
}

//Adopted to Error
extension AppLogger : WarningLogger {
    public func warning(_ warningDetails: LoggerModelReppository)  {
        #if DEBUG
        print("\(warningDetails.message ?? "")")
        #endif
    }
}

