import SwiftUI

struct OKButtonView: View {
    let action: () -> Void

    var body: some View {
        Button("OK") {
            action()
        }
        .frame(width: 220)
        .padding(.vertical, 12)
        .background(Color.blue)
        .foregroundColor(.white)
        .cornerRadius(10)
    }
}
