import SwiftUI

struct LampImageView: View {
    let lampStatus: LampStatus

    var body: some View {
        Group {
            if lampStatus != .removed {
                Image(lampStatus.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 320, height: 460)
            } else {
                Color.clear
                    .frame(width: 320, height: 460)
            }
        }
    }
}
