//
//  ContentView.swift
//  Computer_test3
//
//  Created by electrozone on 3/26/26.
//

import SwiftUI

struct ContentView: View {
    @State private var firstNumber = ""
    @State private var secondNumber = ""
    @State private var resultMessage = "환영합니다."

    var body: some View {
        VStack(spacing: 28) {
            Text("짝수인 경우에만 덧셈 실행")
                .font(.headline)
                .fontWeight(.semibold)
                .padding(.top, 80)

            VStack(spacing: 18) {
                numberField(title: "1번숫자 :", text: $firstNumber)
                numberField(title: "2번숫자 :", text: $secondNumber)
            }

            HStack(spacing: 20) {
                Button("판별하기") {
                    calculateResult()
                }
                .fontWeight(.semibold)

                Button("지우기") {
                    clearInputs()
                }
                .foregroundStyle(.blue)
            }

            Text(resultMessage)
                .font(.body)
                .foregroundStyle(.primary)
                .padding(.top, 8)

            Spacer()
        }
        .padding(.horizontal, 32)
    }

    private func numberField(title: String, text: Binding<String>) -> some View {
        HStack(spacing: 10) {
            Text(title)
                .fontWeight(.semibold)

            TextField("숫자입력", text: text)
                .keyboardType(.numberPad)
                .textFieldStyle(.roundedBorder)
                .frame(width: 90)
                .multilineTextAlignment(.trailing)
        }
    }

    private func calculateResult() {
        guard let firstValue = Int(firstNumber), let secondValue = Int(secondNumber) else {
            resultMessage = "숫자를 입력하세요"
            return
        }

        if NumberParityHelper.isEven(firstValue) && NumberParityHelper.isEven(secondValue) {
            let sum = firstValue + secondValue
            resultMessage = "입력하신 숫자의 합은 \(sum) 입니다."
        } else {
            let difference = firstValue - secondValue
            resultMessage = "입력하신 숫자의 차는 \(difference) 입니다."
        }
    }

    private func clearInputs() {
        firstNumber = ""
        secondNumber = ""
        resultMessage = "환영합니다."
    }
}

#Preview {
    ContentView()
}
