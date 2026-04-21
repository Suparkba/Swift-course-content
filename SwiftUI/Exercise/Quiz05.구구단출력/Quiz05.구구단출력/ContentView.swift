//
//  ContentView.swift
//  Quiz05.구구단출력
//
//  Created by electrozone on 3/27/26.
//

import SwiftUI

struct ContentView: View {
    @State private var danInput: String = ""
    @State private var gugudanResult: [String] = []
    @State private var message: String = "단을 입력하고 단 출력을 누르세요."

    var body: some View {
        VStack(spacing: 20) {
            Text("구구단 출력")
                .font(.title)
                .bold()

            HStack(spacing: 12) {
                TextField("구구단", text: $danInput)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                    .frame(width: 90)

                Button("단 출력") {
                    showGugudan()
                }
                .buttonStyle(.plain)
                .foregroundStyle(.blue)
            }

            VStack(alignment: .leading, spacing: 8) {
                if gugudanResult.isEmpty {
                    Text(message)
                        .foregroundStyle(message == "단을 입력하고 단 출력을 누르세요." ? Color.secondary : .red)
                } else {
                    ForEach(gugudanResult, id: \.self) { line in
                        Text(line)
                    }
                }
            }
            .frame(maxWidth: .infinity, minHeight: 260, alignment: .topLeading)
            .padding()
            .background(Color.gray.opacity(0.15))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding()
    }

    func showGugudan() {
        guard let dan = Int(danInput), (1...9).contains(dan) else {
            gugudanResult = []
            message = "1부터 9까지의 숫자만 입력하세요."
            return
        }

        gugudanResult = makeGugudan(for: dan)
        message = ""
    }

    func makeGugudan(for dan: Int) -> [String] {
        var result: [String] = []

        for number in 1...9 {
            result.append("\(dan) x \(number) = \(dan * number)")
        }

        return result
    }
}

#Preview {
    ContentView()
}
