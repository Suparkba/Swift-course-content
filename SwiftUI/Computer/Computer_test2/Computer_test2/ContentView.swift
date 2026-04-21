//
//  ContentView.swift
//  Computer_test2
//
//  Created by electrozone on 3/26/26.
//

import SwiftUI

struct ContentView: View {
    private enum Field {
        case firstNumber
        case secondNumber
    }

    @State private var firstNumber = ""
    @State private var secondNumber = ""
    @State private var result = CalculatorResult.empty
    @State private var statusMessage = "숫자 연산 입니다."
    @State private var keyboardHeight: CGFloat = 0
    @State private var keyboardObservers: [NSObjectProtocol] = []
    @FocusState private var focusedField: Field?

    private let calculatorService = CalculatorService()
    private var isKeyboardVisible: Bool { keyboardHeight > 0 }

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(spacing: isKeyboardVisible ? 16 : 28) {
                    Text("두개의 숫자 연산")
                        .font(.system(size: isKeyboardVisible ? 24 : 28, weight: .bold))
                        .padding(.top, isKeyboardVisible ? 16 : 32)

                    VStack(spacing: isKeyboardVisible ? 12 : 18) {
                        InputFieldRow(
                            title: "첫번째 숫자 :",
                            placeholder: "1st Number",
                            text: $firstNumber,
                            focusField: $focusedField,
                            equals: .firstNumber
                        )
                        .id(Field.firstNumber)

                        InputFieldRow(
                            title: "두번째 숫자 :",
                            placeholder: "2nd Number",
                            text: $secondNumber,
                            focusField: $focusedField,
                            equals: .secondNumber
                        )
                        .id(Field.secondNumber)
                    }
                    .padding(.top, isKeyboardVisible ? 8 : 20)

                    VStack(spacing: isKeyboardVisible ? 8 : 14) {
                        Button("계산하기", action: calculateValues)
                            .font(.system(size: 20, weight: .semibold))

                        Button("초기화", action: resetValues)
                            .font(.system(size: 20, weight: .semibold))
                    }

                    VStack(spacing: isKeyboardVisible ? 10 : 16) {
                        ResultDisplayRow(title: "덧셈 결과 :", value: result.addition)
                        ResultDisplayRow(title: "뺄셈 결과 :", value: result.subtraction)
                        ResultDisplayRow(title: "곱셈 결과 :", value: result.multiplication)
                        ResultDisplayRow(title: "나눗셈 결과 :", value: result.division)
                    }
                    .padding(.top, isKeyboardVisible ? 8 : 18)

                    Text(statusMessage)
                        .font(.system(size: isKeyboardVisible ? 18 : 20, weight: .medium))
                        .multilineTextAlignment(.center)
                        .padding(.top, isKeyboardVisible ? 4 : 8)

                    Spacer(minLength: isKeyboardVisible ? 12 : 32)
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 24)
                .padding(.bottom, isKeyboardVisible ? 16 : 32)
                .animation(.easeInOut(duration: 0.25), value: isKeyboardVisible)
            }
            .scrollDismissesKeyboard(.never)
            .simultaneousGesture(
                TapGesture().onEnded {
                    focusedField = nil
                }
            )
            .onChange(of: focusedField) { _, newValue in
                guard let newValue else { return }

                withAnimation(.easeInOut(duration: 0.25)) {
                    proxy.scrollTo(newValue, anchor: .top)
                }
            }
            .onAppear {
                registerKeyboardNotifications()
            }
            .onDisappear {
                unregisterKeyboardNotifications()
            }
        }
    }

    private func calculateValues() {
        focusedField = nil

        guard
            let firstValue = Double(firstNumber),
            let secondValue = Double(secondNumber)
        else {
            result = .empty
            statusMessage = "숫자를 올바르게 입력해주세요."
            return
        }

        result = calculatorService.calculate(first: firstValue, second: secondValue)
        statusMessage = "계산이 완료되었습니다."
    }

    private func resetValues() {
        focusedField = nil
        firstNumber = ""
        secondNumber = ""
        result = .empty
        statusMessage = "숫자 연산 입니다."
    }

    private func registerKeyboardNotifications() {
        guard keyboardObservers.isEmpty else { return }

        let willShowObserver = NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillShowNotification,
            object: nil,
            queue: .main
        ) { notification in
            guard
                let frame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect
            else {
                return
            }

            withAnimation(.easeInOut(duration: 0.25)) {
                keyboardHeight = frame.height
            }
        }

        let willHideObserver = NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillHideNotification,
            object: nil,
            queue: .main
        ) { _ in
            withAnimation(.easeInOut(duration: 0.25)) {
                keyboardHeight = 0
            }
        }

        keyboardObservers = [willShowObserver, willHideObserver]
    }

    private func unregisterKeyboardNotifications() {
        keyboardObservers.forEach(NotificationCenter.default.removeObserver)
        keyboardObservers.removeAll()
    }
}

#Preview {
    ContentView()
}
