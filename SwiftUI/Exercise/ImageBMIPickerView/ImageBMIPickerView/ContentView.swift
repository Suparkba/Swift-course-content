//
//  ContentView.swift
//  ImageBMIPickerView
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

struct ContentView: View {
    @State private var height = 170
    @State private var weight = 60
    @State private var bmiValue = 0.0
    @State private var bmiResult = BMIResult(
        title: "계산 전",
        imageName: "bmi",
        color: .gray
    )

    private let heightList = Array(100...200)
    private let weightList = Array(30...200)

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.96, green: 0.94, blue: 0.90),
                    Color(red: 0.88, green: 0.91, blue: 0.93)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                Text("BMI 측정기")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(Color(red: 0.19, green: 0.25, blue: 0.30))

                HStack(spacing: 20) {
                    BMIPickerColumn(
                        pickerTitle: "신장(cm)",
                        numbers: heightList,
                        selectedNumber: $height
                    )
                    .padding(.vertical, 12)
                    .background(Color.white.opacity(0.72))
                    .clipShape(RoundedRectangle(cornerRadius: 24))

                    BMIPickerColumn(
                        pickerTitle: "몸무게(kg)",
                        numbers: weightList,
                        selectedNumber: $weight
                    )
                    .padding(.vertical, 12)
                    .background(Color.white.opacity(0.72))
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                }

                Button("계산하기") {
                    calculateBMI()
                }
                .font(.title3.bold())
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color(red: 0.28, green: 0.47, blue: 0.60))
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 18))

                VStack(spacing: 8) {
                    Text("BMI 결과")
                        .font(.headline)
                        .foregroundStyle(Color(red: 0.31, green: 0.36, blue: 0.38))

                    Text(String(format: "%.1f", bmiValue))
                        .font(.system(size: 40, weight: .bold))
                        .foregroundStyle(bmiResult.color)

                    Text(bmiResult.title)
                        .font(.title3.bold())
                        .foregroundStyle(bmiResult.color)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(Color.white.opacity(0.60))
                .clipShape(RoundedRectangle(cornerRadius: 24))

                Spacer()

                Image(bmiResult.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 180)
                    .padding()
                    .background(Color.white.opacity(0.80))
                    .clipShape(RoundedRectangle(cornerRadius: 28))
            }
            .padding()
        }
    }

    private func calculateBMI() {
        let meterHeight = Double(height) / 100
        let bmi = Double(weight) / (meterHeight * meterHeight)

        bmiValue = bmi

        if bmi <= 18.4 {
            bmiResult = BMIResult(title: "저체중", imageName: "underweight", color: .mint)
        } else if bmi <= 22.9 {
            bmiResult = BMIResult(title: "정상체중", imageName: "normal", color: .green)
        } else if bmi <= 24.9 {
            bmiResult = BMIResult(title: "과체중", imageName: "risk", color: .yellow)
        } else if bmi <= 29.9 {
            bmiResult = BMIResult(title: "비만", imageName: "overweight", color: .orange)
        } else {
            bmiResult = BMIResult(title: "고도비만", imageName: "obese", color: .red)
        }
    }
}

#Preview {
    ContentView()
}
