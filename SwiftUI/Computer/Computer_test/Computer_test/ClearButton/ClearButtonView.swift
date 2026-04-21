import SwiftUI

struct ClearButtonView: View {
    let action: () -> Void

    var body: some View {
        Button("Clear") {
            action()
        }
        .frame(width: 220)
        .padding(.vertical, 12)
        .background(Color.white)
        .foregroundColor(.red)
        .overlay(
            RoundedRectangle(cornerRadius: 0)
                .stroke(Color.red, lineWidth: 1)
        )
    }
}
