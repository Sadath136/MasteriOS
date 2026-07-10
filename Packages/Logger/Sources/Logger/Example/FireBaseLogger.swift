//
//  FireBaseLogger.swift
//  MachineCoding
//
//  Created by Sadath S on 10/07/26.
//

import Foundation

/// Example of Doing Crashlytics with Firebase
class FireBaseLogger: ErrorLogger {
    public func error(_ errorDetails: any LoggerModelReppository) {
        if let crashLyticsModel = errorDetails as? CrashLyticsModel {
            print("FireBase Logger \(crashLyticsModel)")
        }
    }
 }

// Example of Doing Analytics with Firebase
extension FireBaseLogger: InfoLogger {
    public func info(_ infoDetails: any LoggerModelReppository) {
        if let infoDetails = infoDetails as? CrashLyticsModel {
            print("FireBase Logger \(infoDetails)")
        }
    }
 }

