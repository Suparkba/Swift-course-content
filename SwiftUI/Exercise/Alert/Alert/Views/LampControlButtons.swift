import SwiftUI

struct LampControlButtons: View {
    let onTap: () -> Void
    let offTap: () -> Void
    let removeTap: () -> Void

    var body: some View {
        HStack {
            Button("켜기", action: onTap)
            Spacer()
            Button("끄기", action: offTap)
            Spacer()
            Button("제거", action: removeTap)
        }
        .foregroundStyle(.blue)
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 24)
        .padding(.bottom, 36)
    }
}
