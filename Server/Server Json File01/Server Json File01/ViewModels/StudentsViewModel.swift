//
//  StudentsViewModel.swift
//  Server Json File01
//

import Foundation
import Observation

@Observable
final class StudentsViewModel {
    private(set) var students: [Student] = []
    private(set) var errorMessage: String?

    private let studentService: StudentService

    init(studentService: StudentService = StudentService()) {
        self.studentService = studentService
    }

    @MainActor
    func loadStudents() async {
        do {
            errorMessage = nil
            students = try await studentService.fetchStudents()
        } catch {
            errorMessage = "학생 정보를 불러오지 못했습니다."
            students = []
        }
    }
}
