//
//  LoggerRepository.swift
//  MachineCoding
//
//  Created by Sadath S on 10/07/26.
//

import Foundation

/// Interface Segregation Principle
public protocol ErrorLogger {
    func error(_ errorDetails: LoggerModelReppository)
}

public protocol DebugLogger {
    func debug(_ debugDetails: LoggerModelReppository)
}

public protocol InfoLogger {
    func info(_ infoDetails: LoggerModelReppository)
}

public protocol WarningLogger {
    func warning(_ warningDetails: LoggerModelReppository)
}
