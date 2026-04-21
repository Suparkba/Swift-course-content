import SwiftUI

struct ThirdPage: View {
    @State private var selectedDate = Date()

    private let blinkingBackgroundColors: [Color] = [.blue, .red]

    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd EEE HH:mm:ss"
        return formatter
    }

    private func isSelectedDateMatchingCurrentDate(_ currentDate: Date) -> Bool {
        Calendar.current.isDate(currentDate, equalTo: selectedDate, toGranularity: .minute)
    }

    private func backgroundColor(for currentDate: Date) -> Color {
        guard isSelectedDateMatchingCurrentDate(currentDate) else {
            return .white
        }

        let colorIndex = Calendar.current.component(.second, from: currentDate) % blinkingBackgroundColors.count
        return blinkingBackgroundColors[colorIndex]
    }

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let currentDate = context.date

            ZStack {
                backgroundColor(for: currentDate)
                    .ignoresSafeArea()

                VStack {
                    Text("현재시간 : \(currentDate, formatter: dateFormatter)")

                    DatePicker(
                        "",
                        selection: $selectedDate,
                        in: Date()...,
                        displayedComponents: [.date, .hourAndMinute]
                    )
                    .labelsHidden()
                    .datePickerStyle(.wheel)
                    .padding()

                    Text("선택시간 : \(selectedDate, formatter: dateFormatter)")
                }
                .padding()
            }
        }
    }
}

#Preview {
    ThirdPage()
}
