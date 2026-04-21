//
//  ContentView.swift
//  Computer_test
//
//  Created by electrozone on 3/26/26.
//

import SwiftUI

struct ContentView: View {
    @State private var productName = ""
    @State private var screenSize = ""
    @State private var weight = ""
    @State private var bag = ""
    @State private var color = ""

    var body: some View {
        VStack(spacing: 28) {
            InfoSectionView(
                productName: $productName,
                screenSize: $screenSize,
                weight: $weight,
                bag: $bag,
                color: $color
            )

            VStack(spacing: 12) {
                OKButtonView(action: fillFields)
                ClearButtonView(action: clearFields)
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 8)
            .padding(.bottom, 12)
        }
        .padding()
    }

    private func fillFields() {
        productName = "맥북프로"
        screenSize = "16"
        weight = "2.56"
        bag = "false"
        color = "백"
    }

    private func clearFields() {
        productName = ""
        screenSize = ""
        weight = ""
        bag = ""
        color = ""
    }
}

#Preview {
    ContentView()
}
