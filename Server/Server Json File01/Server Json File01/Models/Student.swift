//
//  Student.swift
//  Server Json File01
//

import Foundation

struct Student: Identifiable, Decodable {
    let code: String
    let phone: String
    let name: String
    let dept: String

    var id: String { code }
}
