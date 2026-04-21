//
//  SecondView.swift
//  Quiz15
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

struct SecondView: View {
    @EnvironmentObject private var lampData: LampData

    // 화면의 "off" 스위치는 실제 상태값인 isOn과 의미가 반대라서
    // 값을 보여줄 때와 저장할 때 둘 다 반대로 바꿔서 연결한다.
    private var lampOffBinding: Binding<Bool> {
        Binding(
            get: {
                if lampData.isOn {
                    return false
                } else {
                    return true
                }
            },
            set: { newValue in
                if newValue {
                    lampData.isOn = false
                } else {
                    lampData.isOn = true
                }
            }
        )
    }

    var body: some View {
        VStack {
            Spacer()

            VStack(spacing: 24) {
                HStack(spacing: 10) {
                    Text("Off")
                        .font(.title3)

                    Toggle("", isOn: lampOffBinding)
                        .labelsHidden()
                        .fixedSize()
                }

                HStack(spacing: 10) {
                    Text("Red")
                        .font(.title3)

                    Toggle("", isOn: $lampData.isRed)
                        .labelsHidden()
                        .fixedSize()
                        .disabled(!lampData.isOn)
                }
            }

            Spacer()
        }
        .padding()
        .navigationTitle("전구선택 화면")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    SecondView()
        .environmentObject(LampData())
}
