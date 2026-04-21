import SwiftUI

struct ImageLoopView: View {
    let imageList: [ImageItem]

    @State private var currentIndex = 0

    var body: some View {
        VStack(spacing: 20) {
            Text("3초마다 이미지 무한 반복")
                .font(.title2)
                .fontWeight(.bold)

            Text(currentImage.name)
                .font(.headline)
                .foregroundStyle(.secondary)

            Image(currentImage.name)
                .resizable()
                .scaledToFill()
                .frame(width: 320, height: 360)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .padding()
        .task {
            await startLoop()
        }
    }

    private var currentImage: ImageItem {
        imageList[currentIndex]
    }

    private func startLoop() async {
        guard imageList.count > 1 else { return }

        while true {
            try? await Task.sleep(for: .seconds(3))
            nextImage()
        }
    }

    private func nextImage() {
        currentIndex += 1

        if currentIndex >= imageList.count {
            currentIndex = 0
        }
    }
}

#Preview {
    ImageLoopView(
        imageList: [
            ImageItem(name: "flower_01"),
            ImageItem(name: "flower_02"),
            ImageItem(name: "flower_03")
        ]
    )
}
