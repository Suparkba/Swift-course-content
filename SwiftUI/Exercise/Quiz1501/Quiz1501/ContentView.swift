//
//  ContentView.swift
//  Quiz15
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            LampHomeView()
        }
    }
}

struct LampHomeView: View {
    @EnvironmentObject private var lampData: LampData

    private var lampImageName: String {
        if !lampData.isOn {
            return "lamp_off"
        }

        return lampData.isRed ? "lamp_x" : "lamp_on"
    }

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(lampImageName)
                .resizable()
                .scaledToFit()
                .frame(width: 230, height: 300)

            Spacer()
        }
        .padding()
        .navigationTitle("메인 화면")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink("선택") {
                    SecondView()
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(LampData())
}
