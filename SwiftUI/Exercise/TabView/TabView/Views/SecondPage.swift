import SwiftUI

struct SecondPage: View {
    @State private var isLightOn = true

    var body: some View {
        VStack(spacing: 20) {
            Image(isLightOn ? "KakaoTalk_Photo_2026-03-27-12-22-45 1" : "KakaoTalk_Photo_2026-03-27-12-22-45 2")
                .resizable()
                .scaledToFit()
                .frame(width: 300, height: 300)

            HStack(spacing: 28) {
                Text("축소")
                    .font(.headline)

                HStack(spacing: 12) {
                    Text("켜짐")
                        .font(.headline)
                    Toggle("", isOn: $isLightOn)
                        .labelsHidden()
                }
            }
        }
        .padding()
    }
}

#Preview {
    SecondPage()
}
