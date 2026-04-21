//
//  CalculatorResult.swift
//  Computer_test2
//
//  Created by electrozone on 3/26/26.
//

import Foundation

struct CalculatorResult {
    let addition: String
    let subtraction: String
    let multiplication: String
    let division: String

    static let empty = CalculatorResult(
        addition: "",
        subtraction: "",
        multiplication: "",
        division: ""
    )
}
