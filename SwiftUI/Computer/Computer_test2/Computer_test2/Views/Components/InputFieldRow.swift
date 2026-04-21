//
//  InputFieldRow.swift
//  Computer_test2
//
//  Created by electrozone on 3/26/26.
//

import SwiftUI

struct InputFieldRow<Field: Hashable>: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    let focusField: FocusState<Field?>.Binding
    let equals: Field

    var body: some View {
        HStack(spacing: 12) {
            Text(title)
                .font(.system(size: 19, weight: .semibold))
                .foregroundStyle(.primary)
                .frame(width: 120, alignment: .trailing)

            TextField(placeholder, text: $text)
                .keyboardType(.decimalPad)
                .focused(focusField, equals: equals)
                .textFieldStyle(.roundedBorder)
                .frame(maxWidth: 180, minHeight: 36)
                .onTapGesture {
                    focusField.wrappedValue = equals
                }
        }
    }
}
