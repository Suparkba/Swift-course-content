//
//  ContentView.swift
//  Quiz15
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isOn = true
    @State private var isRed = false

    var body: some View {
        NavigationStack {
            LampHomeView(isOn: $isOn, isRed: $isRed)
        }
    }
}

struct LampHomeView: View {
    @Binding var isOn: Bool
    @Binding var isRed: Bool

    private var lampImageName: String {
        if !isOn {
            return "lamp_off"
        }

        return isRed ? "lamp_x" : "lamp_on"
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
                    SecondView(isOn: $isOn, isRed: $isRed)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
