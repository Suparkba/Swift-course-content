//
//  CalculatorView.swift
//  TextFieldSwitchCalc
//
//  Created by electrozone on 3/27/26.
//

import SwiftUI

struct CalculatorView: View {
    @State private var firstNumberText: String = ""
    @State private var secondNumberText: String = ""

    @State private var isAdditionEnabled: Bool = false
    @State private var isSubtractionEnabled: Bool = false
    @State private var isMultiplicationEnabled: Bool = false
    @State private var isDivisionEnabled: Bool = false

    @State private var additionResultText: String = ""
    @State private var subtractionResultText: String = ""
    @State private var multiplicationResultText: String = ""
    @State private var divisionResultText: String = ""

    @FocusState private var focusedField: InputField?

    private let calculatorLogic = CalculatorLogic()
    private let formWidth: CGFloat = 286
    private let actionButtonSpacing: CGFloat = 8
    private let inputLabelWidth: CGFloat = 86
    private let resultLabelWidth: CGFloat = 64
    private let toggleLabelWidth: CGFloat = 46

    private var actionButtonWidth: CGFloat {
        (formWidth - actionButtonSpacing) / 2
    }

    var body: some View {
        GeometryReader { geometry in
            let isKeyboardShowing = focusedField != nil
            let topPadding = isKeyboardShowing ? 18.0 : 72.0
            let sectionSpacing = isKeyboardShowing ? 12.0 : 20.0
            let resultTopPadding = isKeyboardShowing ? 24.0 : 60.0

            ScrollView {
                VStack(spacing: sectionSpacing) {
                    Text("간단한 계산기")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(titleColor)
                        .padding(.top, topPadding)

                    VStack(spacing: 10) {
                        inputRow(title: "첫번째 숫자", value: $firstNumberText, field: .firstNumber)
                        inputRow(title: "두번째 숫자", value: $secondNumberText, field: .secondNumber)
                    }
                    .padding(.top, isKeyboardShowing ? 10 : 18)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 16)
                    .background(cardBackground)
                    .frame(width: formWidth)

                    CalculatorActionButtonsView(
                        calculateAction: calculateResults,
                        clearAction: clearAllValues
                    )
                    .frame(width: formWidth)

                    operationToggleSection

                    VStack(spacing: 10) {
                        resultRow(title: "덧셈", value: additionResultText, placeholder: "덧셈 결과")
                        resultRow(title: "뺄셈", value: subtractionResultText, placeholder: "뺄셈 결과")
                        resultRow(title: "곱셈", value: multiplicationResultText, placeholder: "곱셈 결과")
                        resultRow(title: "나눗셈", value: divisionResultText, placeholder: "나눗셈 결과")
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 16)
                    .background(cardBackground)
                    .frame(width: formWidth)
                    .padding(.top, resultTopPadding)
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 24)
                .padding(.bottom, isKeyboardShowing ? 16 : 28)
                .frame(maxWidth: .infinity, alignment: .top)
                .frame(minHeight: geometry.size.height, alignment: .top)
                .animation(.easeInOut(duration: 0.25), value: isKeyboardShowing)
            }
        }
        .scrollDismissesKeyboard(.interactively)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.98, green: 0.96, blue: 0.93),
                    Color(red: 0.95, green: 0.96, blue: 0.94)
                ],
                startPoint: .topLeading,
                endPoint: .bottom
            )
        )
        .keyboardResponsive()
        .onTapGesture {
            focusedField = nil
        }
    }

    private var operationToggleSection: some View {
        VStack(spacing: 6) {
            HStack(spacing: actionButtonSpacing) {
                toggleRow(title: "덧셈", isOn: $isAdditionEnabled)
                toggleRow(title: "뺄셈", isOn: $isSubtractionEnabled)
            }

            HStack(spacing: actionButtonSpacing) {
                toggleRow(title: "곱셈", isOn: $isMultiplicationEnabled)
                toggleRow(title: "나눗셈", isOn: $isDivisionEnabled)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 14)
        .background(cardBackground)
        .frame(width: formWidth)
    }

    private func inputRow(title: String, value: Binding<String>, field: InputField) -> some View {
        HStack(spacing: 4) {
            Text("\(title):")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(labelColor)
                .frame(width: inputLabelWidth, alignment: .leading)

            TextField("0", text: value)
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.trailing)
                .padding(.horizontal, 12)
                .frame(height: 38)
                .background(inputBackgroundColor)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(inputBorderColor, lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .foregroundStyle(valueColor)
                .tint(primaryAccentColor)
                .focused($focusedField, equals: field)
        }
    }

    private func toggleRow(title: String, isOn: Binding<Bool>) -> some View {
        HStack(spacing: 1) {
            Text(title)
                .font(.subheadline)
                .foregroundStyle(labelColor)
                .frame(width: toggleLabelWidth, alignment: .leading)
                .lineLimit(1)

            Spacer(minLength: 0)

            Toggle("", isOn: isOn)
                .labelsHidden()
                .scaleEffect(0.82)
                .tint(primaryAccentColor)
        }
        .frame(width: actionButtonWidth, alignment: .leading)
    }

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(Color.white.opacity(0.82))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white.opacity(0.7), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.05), radius: 14, y: 6)
    }

    private func resultRow(title: String, value: String, placeholder: String) -> some View {
        HStack(spacing: 4) {
            Text("\(title):")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(labelColor)
                .frame(width: resultLabelWidth, alignment: .leading)

            TextField(placeholder, text: .constant(value))
                .multilineTextAlignment(.trailing)
                .padding(.horizontal, 12)
                .frame(height: 38)
                .background(resultBackgroundColor)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(resultBorderColor, lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .foregroundStyle(valueColor)
                .disabled(true)
        }
    }

    private var titleColor: Color {
        Color(red: 0.16, green: 0.21, blue: 0.26)
    }

    private var labelColor: Color {
        Color(red: 0.31, green: 0.35, blue: 0.38)
    }

    private var valueColor: Color {
        Color(red: 0.18, green: 0.22, blue: 0.26)
    }

    private var primaryAccentColor: Color {
        Color(red: 0.16, green: 0.39, blue: 0.52)
    }

    private var inputBackgroundColor: Color {
        Color(red: 0.99, green: 0.98, blue: 0.96)
    }

    private var inputBorderColor: Color {
        Color(red: 0.84, green: 0.87, blue: 0.85)
    }

    private var resultBackgroundColor: Color {
        Color(red: 0.97, green: 0.95, blue: 0.92)
    }

    private var resultBorderColor: Color {
        Color(red: 0.87, green: 0.83, blue: 0.79)
    }

    private func calculateResults() {
        focusedField = nil

        guard
            let firstNumber = Double(firstNumberText),
            let secondNumber = Double(secondNumberText)
        else {
            clearResultsOnly()
            return
        }

        additionResultText = isAdditionEnabled
            ? calculatorLogic.formatResult(calculatorLogic.add(firstNumber: firstNumber, secondNumber: secondNumber))
            : ""

        subtractionResultText = isSubtractionEnabled
            ? calculatorLogic.formatResult(calculatorLogic.subtract(firstNumber: firstNumber, secondNumber: secondNumber))
            : ""

        multiplicationResultText = isMultiplicationEnabled
            ? calculatorLogic.formatResult(calculatorLogic.multiply(firstNumber: firstNumber, secondNumber: secondNumber))
            : ""

        if isDivisionEnabled {
            if let divisionResult = calculatorLogic.divide(firstNumber: firstNumber, secondNumber: secondNumber) {
                divisionResultText = calculatorLogic.formatResult(divisionResult)
            } else {
                divisionResultText = "0으로 나눌 수 없음"
            }
        } else {
            divisionResultText = ""
        }
    }

    private func clearAllValues() {
        focusedField = nil
        firstNumberText = ""
        secondNumberText = ""
        isAdditionEnabled = false
        isSubtractionEnabled = false
        isMultiplicationEnabled = false
        isDivisionEnabled = false
        clearResultsOnly()
    }

    private func clearResultsOnly() {
        additionResultText = ""
        subtractionResultText = ""
        multiplicationResultText = ""
        divisionResultText = ""
    }
}

private extension CalculatorView {
    enum InputField {
        case firstNumber
        case secondNumber
    }
}

#Preview {
    CalculatorView()
}
