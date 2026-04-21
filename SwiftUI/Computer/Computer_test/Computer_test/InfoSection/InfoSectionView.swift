import SwiftUI

struct InfoSectionView: View {
    @Binding var productName: String
    @Binding var screenSize: String
    @Binding var weight: String
    @Binding var bag: String
    @Binding var color: String

    var body: some View {
        VStack(spacing: 28) {
            Text("Computer 사양")
                .font(.title)
                .bold()
                .padding(.bottom, 8)

            VStack(spacing: 18) {
                InputRowView(title: "제품명", text: $productName)
                InputRowView(title: "화면 크기", text: $screenSize)
                InputRowView(title: "무게", text: $weight)
                InputRowView(title: "가방", text: $bag)
                InputRowView(title: "색상", text: $color)
            }
        }
    }
}

private struct InputRowView: View {
    let title: String
    @Binding var text: String

    var body: some View {
        HStack(spacing: 16) {
            Text(title)
                .frame(width: 80, alignment: .leading)

            TextField("\(title) 입력", text: $text)
                .textFieldStyle(.roundedBorder)
        }
    }
}
