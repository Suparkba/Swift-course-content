//
//  CalculatorActionButtonsView.swift
//  TextFieldSwitchCalc
//
//  Created by electrozone on 3/27/26.
//

import SwiftUI

struct CalculatorActionButtonsView: View {
    let calculateAction: () -> Void
    let clearAction: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            Button("계산하기", action: calculateAction)
                .font(.subheadline.weight(.semibold))
                .frame(maxWidth: .infinity)
                .frame(height: 40)
                .background(
                    LinearGradient(
                        colors: [
                            Color(red: 0.17, green: 0.36, blue: 0.44),
                            Color(red: 0.24, green: 0.5, blue: 0.57)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(color: Color.black.opacity(0.12), radius: 10, y: 5)

            Button("지우기", action: clearAction)
                .font(.subheadline.weight(.semibold))
                .frame(maxWidth: .infinity)
                .frame(height: 40)
                .background(
                    LinearGradient(
                        colors: [
                            Color(red: 0.71, green: 0.36, blue: 0.28),
                            Color(red: 0.83, green: 0.49, blue: 0.35)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(color: Color.black.opacity(0.12), radius: 10, y: 5)
        }
    }
}

#Preview {
    CalculatorActionButtonsView(calculateAction: {}, clearAction: {})
        .padding()
}
