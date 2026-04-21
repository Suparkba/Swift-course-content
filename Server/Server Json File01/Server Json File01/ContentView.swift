//
//  ContentView.swift
//  Server Json File01
//
//  Created by electrozone on 3/31/26.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = StudentsViewModel()

    var body: some View {
        NavigationStack {
            List(viewModel.students) { student in
                StudentRowView(student: student)
            }
            .listStyle(.plain)
            .navigationTitle("Students")
            .overlay {
                if let errorMessage = viewModel.errorMessage {
                    ContentUnavailableView(
                        "오류",
                        systemImage: "exclamationmark.triangle",
                        description: Text(errorMessage)
                    )
                }
            }
            .task {
                await viewModel.loadStudents()
            }
        }
    }
}

#Preview {
    ContentView()
}
