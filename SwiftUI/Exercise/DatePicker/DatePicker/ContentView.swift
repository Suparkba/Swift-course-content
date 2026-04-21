//
//  ContentView.swift
//  DatePicker
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI
internal import Combine

struct ContentView: View {
    
    @State private var currentDate = Date()
    @State private var selectedDate = Date()
    @State private var blinkingColorIndex = 0
    
    let currentTimeTimer = Timer.publish(every: 1, on: .main, in: .default).autoconnect()
    let blinkingBackgroundColors: [Color] = [.blue, .red]
    
    var dateFormatter : DateFormatter{
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd EEE HH:mm:ss"
        return formatter
    }
    
    var currentBackgroundColor: Color {
        if isSelectedDateMatchingCurrentDate() {
            return blinkingBackgroundColors[blinkingColorIndex]
        }
        
        return .white
    }
    
    func isSelectedDateMatchingCurrentDate() -> Bool {
        Calendar.current.isDate(currentDate, equalTo: selectedDate, toGranularity: .minute)
    }
    
    func updateCurrentDateAndBackground(using newDate: Date) {
        currentDate = newDate
        
        if isSelectedDateMatchingCurrentDate() {
            blinkingColorIndex = (blinkingColorIndex + 1) % blinkingBackgroundColors.count
        } else {
            blinkingColorIndex = 0
        }
    }
    
    var body: some View {
        ZStack {
            currentBackgroundColor
                .ignoresSafeArea()
            
            VStack {
                Text("현재시간 : \(currentDate, formatter: dateFormatter)")
                // Date()... : 현재일 부터 미래만 선택 가능
                // ...Date() : 현재일 부터 과거만 선택 가능
                // in이 없으면 날짜 제한없이 사용가능
                // 한 화면에서 바뀌는건 State에 정의 해줘야함
                DatePicker("", selection: $selectedDate, in: Date()..., displayedComponents:
                            [.date, .hourAndMinute])
                .labelsHidden()
                .datePickerStyle(.wheel) // . compact, .graphical, .wheel
                .padding()
                
                Text("선택시간 : \(selectedDate, formatter: dateFormatter)")
            }
            .padding()
        }
        .onReceive(currentTimeTimer, perform: { input in
            updateCurrentDateAndBackground(using: input)
        })
    }
}

#Preview {
    ContentView()
}
