//
//  Quiz15App.swift
//  Quiz15
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

@main
struct Quiz15App: App {
    @StateObject private var lampData = LampData()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(lampData)
        }
    }
}
