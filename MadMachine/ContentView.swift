//
//  ContentView.swift
//  MadMachine
//
//  Created by Sadath S on 02/07/26.
//

import SwiftUI
import AppTheming
import Logger

struct ContentView: View {
    
    @StateObject var themeingObject = AppThemeManager.shared
    
    var body: some View {
        NavigationView {
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, world!")
                    .typography(.poppinsBold, fontSize: .customSize(30))
                    .background(
                        Color(themeingObject.currentAppColors.primaryColor)
                    )
                    .onTapGesture {
                        Task {
                           await LoggerManager.shared.logError(AppLogger(), errorDetails: LoggerModel(fileName: #file, functionName: #function, lineNumber: #line, timestamp: "123", message: "Checker"))
                        }
                        
                    }
                NavigationLink("Go to Secound screen") {
                    SecoundView()
                }
            }
            .padding()
        }
        .preferredColorScheme(themeingObject.appTheme.colorScheme)
        .environmentObject(themeingObject)
    }
}


struct SecoundView: View {
    @EnvironmentObject var themeingObject: AppThemeManager
    
    var body: some View {
        Button {
            themeingObject.app = .swiggy
            
        } label: {
            Text("Change Theme")
        }
    }
}

#Preview {
    ContentView()
}

