//
//  LoggerModel.swift
//  MachineCoding
//
//  Created by Sadath S on 10/07/26.
//

import Foundation

public protocol LoggerModelReppository {
    var fileName: String? {get set}
    var functionName: String? {get set}
    var lineNumber: Int? {get set}
    var timestamp: String? {get set}
    var message: String? {get set}
}


/// Struct Used For App Normal Loggin Suppose in future you need separate Logging Details for Ananlytics or Firebase create another struct with same Protocol and add new Keys
public struct LoggerModel: LoggerModelReppository {
    
    public init(fileName: String? = nil, functionName: String? = nil, lineNumber: Int? = nil, timestamp: String? = nil, message: String? = nil) {
        self.fileName = fileName
        self.functionName = functionName
        self.lineNumber = lineNumber
        self.timestamp = timestamp
        self.message = message
    }
    
    public var fileName: String?
    public var functionName: String?
    public var lineNumber: Int?
    public var timestamp: String?
    public var message: String?
}


// Examples Models

//Used For FireBaseCrashLytics
public struct CrashLyticsModel: LoggerModelReppository {
    public var fileName: String?
    public var functionName: String?
    public var lineNumber: Int?
    public var timestamp: String?
    public var message: String?
    public var crashError: String? // Here a new event key is introduced
}

/*
//Used For Analytics
struct AnalyticsModel: LoggerModelReppository {
    var fileName: String?
    var functionName: String?
    var lineNumber: Int?
    var timestamp: String?
    var message: String?
    var eventName: String? // Here a new event key is introduced
}
*/
