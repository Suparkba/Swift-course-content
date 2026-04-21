//
//  ResultDisplayRow.swift
//  Computer_test2
//
//  Created by electrozone on 3/26/26.
//

import SwiftUI

struct ResultDisplayRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack(spacing: 12) {
            Text(title)
                .font(.system(size: 19, weight: .semibold))
                .foregroundStyle(.primary)
                .frame(width: 120, alignment: .trailing)

            RoundedRectangle(cornerRadius: 10)
                .fill(Color(.systemGray6))
                .frame(height: 38)
                .overlay(
                    Text(value)
                        .font(.system(size: 19))
                        .foregroundStyle(value.isEmpty ? .secondary : .primary)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .padding(.horizontal, 12)
                )
                .frame(maxWidth: 180)
        }
    }
}
