//
//  QueryModel.swift
//  ServerJsonCardList
//
//  Created by electrozone on 3/31/26.
//

import SwiftUI

struct QueryModel {
    func loadData(url: URL) async throws -> [MovieJSON] {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            throw QueryError.httpStatus(httpResponse.statusCode)
        }

        return try JSONDecoder().decode([MovieJSON].self, from: data)
    }
}

enum QueryError: LocalizedError {
    case httpStatus(Int)

    var errorDescription: String? {
        switch self {
        case .httpStatus(let code):
            return "서버 응답 오류: HTTP \(code)"
        }
    }
}
