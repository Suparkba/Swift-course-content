//
//  StudentService.swift
//  Server Json File01
//

import Foundation

struct StudentService {
    private let studentsURL = URL(string: "https://zeushahn.github.io/Test/ios/student.json")!

    func fetchStudents() async throws -> [Student] {
        let (data, response) = try await URLSession.shared.data(from: studentsURL)

        guard let httpResponse = response as? HTTPURLResponse,
              200 ..< 300 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode([Student].self, from: data)
    }
}
