//
//  CalculatorService.swift
//  Computer_test2
//
//  Created by electrozone on 3/26/26.
//

import Foundation

struct CalculatorService {
    func calculate(first firstValue: Double, second secondValue: Double) -> CalculatorResult {
        CalculatorResult(
            addition: formattedValue(add(firstValue, secondValue)),
            subtraction: formattedValue(subtract(firstValue, secondValue)),
            multiplication: formattedValue(multiply(firstValue, secondValue)),
            division: divide(firstValue, secondValue)
        )
    }

    func add(_ lhs: Double, _ rhs: Double) -> Double {
        lhs + rhs
    }

    func subtract(_ lhs: Double, _ rhs: Double) -> Double {
        lhs - rhs
    }

    func multiply(_ lhs: Double, _ rhs: Double) -> Double {
        lhs * rhs
    }

    func divide(_ lhs: Double, _ rhs: Double) -> String {
        guard rhs != 0 else {
            return "0으로 나눌 수 없습니다."
        }

        return formattedValue(lhs / rhs)
    }

    private func formattedValue(_ value: Double) -> String {
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            return String(Int(value))
        }

        return String(format: "%.2f", value)
    }
}
