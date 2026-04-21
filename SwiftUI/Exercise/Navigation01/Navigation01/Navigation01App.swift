//
//  NavigationApp.swift
//  Navigation
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

@main
struct Navigation01App: App {
    @StateObject private var lampData = LampData() // *******
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(lampData)  // *******
        }
    }
}
