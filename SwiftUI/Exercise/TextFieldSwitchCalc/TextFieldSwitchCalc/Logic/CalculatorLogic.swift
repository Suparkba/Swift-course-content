//
//  CalculatorLogic.swift
//  TextFieldSwitchCalc
//
//  Created by electrozone on 3/27/26.
//

import Foundation

struct CalculatorLogic {
    func add(firstNumber: Double, secondNumber: Double) -> Double {
        firstNumber + secondNumber
    }

    func subtract(firstNumber: Double, secondNumber: Double) -> Double {
        firstNumber - secondNumber
    }

    func multiply(firstNumber: Double, secondNumber: Double) -> Double {
        firstNumber * secondNumber
    }

    func divide(firstNumber: Double, secondNumber: Double) -> Double? {
        guard secondNumber != 0 else { return nil }
        return firstNumber / secondNumber
    }

    func formatResult(_ resultNumber: Double) -> String {
        if resultNumber.truncatingRemainder(dividingBy: 1) == 0 {
            return String(format: "%.1f", resultNumber)
        }

        return String(format: "%.5f", resultNumber)
            .replacingOccurrences(of: #"0+$"#, with: "", options: .regularExpression)
            .replacingOccurrences(of: #"\.$"#, with: "", options: .regularExpression)
    }
}
