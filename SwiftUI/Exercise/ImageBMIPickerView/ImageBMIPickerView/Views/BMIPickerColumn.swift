//
//  BMIPickerColumn.swift
//  ImageBMIPickerView
//

import SwiftUI

struct BMIPickerColumn: View {
    let pickerTitle: String
    let numbers: [Int]
    @Binding var selectedNumber: Int

    var body: some View {
        VStack {
            Text(pickerTitle)
                .font(.headline)

            Picker(pickerTitle, selection: $selectedNumber) {
                ForEach(numbers, id: \.self) { number in
                    Text("\(number)")
                        .tag(number)
                }
            }
            .pickerStyle(.wheel)
            .frame(maxWidth: .infinity)
            .frame(height: 180)
            .clipped()
        }
        .frame(maxWidth: .infinity)
    }
}
