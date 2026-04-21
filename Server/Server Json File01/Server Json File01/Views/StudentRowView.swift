//
//  StudentRowView.swift
//  Server Json File01
//

import SwiftUI

struct StudentRowView: View {
    let student: Student

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("성명 : \(student.name)")
                .font(.headline)
            Text("학번 : \(student.code)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}
