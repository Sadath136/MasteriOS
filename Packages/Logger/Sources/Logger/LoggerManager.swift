//
//  LoggerManager.swift
//  MachineCoding
//
//  Created by Sadath S on 10/07/26.
//

import Foundation

/// Used Actor because from Anywhere we can call Log Parallelly and Concurrently
public actor LoggerManager {
    public static let shared = LoggerManager()
    private init() {}
    
    public func logError(_ error: ErrorLogger, errorDetails: LoggerModelReppository) {
        error.error(errorDetails)
    }
    
    public func logInfo(_ info: InfoLogger, infoDetails: LoggerModelReppository) {
         info.info(infoDetails)
    }
    
    public func logWarning(_ warning: WarningLogger, warningDetails: LoggerModelReppository)  {
        warning.warning(warningDetails)
    }

    public func logDebug(_ debug: DebugLogger, debugDetails: LoggerModelReppository)  {
         debug.debug(debugDetails)
    }
}
