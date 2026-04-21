//
//  ContentView.swift
//  Quiz06
//
//  Created by electrozone on 3/27/26.
//

import SwiftUI

struct ContentView: View {
    private let mainImageWidth: CGFloat = 300
    private let mainImageHeight: CGFloat = 440
    private let cardInset: CGFloat = 16

    private let flowerImages = [
        "flower_01",
        "flower_02",
        "flower_03",
        "flower_04",
        "flower_05",
        "flower_06"
    ]

    @State private var currentIndex = 0
    private var nextIndex: Int {
        (currentIndex + 1) % flowerImages.count
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.98, green: 0.93, blue: 0.95),
                    Color(red: 0.94, green: 0.97, blue: 0.94)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 28) {
                Text("\(flowerImages[currentIndex]).png")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(Color(red: 0.24, green: 0.19, blue: 0.24))
                    .padding(.top, 12)

                ZStack {
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .fill(.white.opacity(0.72))
                        .overlay {
                            RoundedRectangle(cornerRadius: 28, style: .continuous)
                                .stroke(
                                    LinearGradient(
                                        colors: [
                                            Color.white.opacity(0.95),
                                            Color(red: 0.86, green: 0.73, blue: 0.79)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 1.6
                                )
                        }
                        .shadow(color: .black.opacity(0.10), radius: 20, x: 0, y: 12)

                    Image(flowerImages[currentIndex])
                        .resizable()
                        .scaledToFill()
                        .frame(width: mainImageWidth, height: mainImageHeight)
                        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                }
                .overlay(alignment: .topTrailing) {
                    Image(flowerImages[nextIndex])
                        .resizable()
                        .scaledToFill()
                        .frame(width: 88, height: 118)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .overlay {
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .stroke(.white.opacity(0.85), lineWidth: 1.4)
                        }
                        .shadow(color: .black.opacity(0.18), radius: 10, x: 0, y: 8)
                        .offset(x: -16, y: 16)
                }
                .frame(
                    width: mainImageWidth + (cardInset * 2),
                    height: mainImageHeight + (cardInset * 2)
                )

                HStack(spacing: 16) {
                    navigationButton(title: "👈 이전", color: Color(red: 0.86, green: 0.52, blue: 0.63)) {
                        moveToPreviousImage()
                    }

                    navigationButton(title: "다음 👉", color: Color(red: 0.46, green: 0.71, blue: 0.55)) {
                        moveToNextImage()
                    }
                }
                .padding(.horizontal, 8)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 32)
        }
    }

    private func moveToPreviousImage() {
        currentIndex = (currentIndex - 1 + flowerImages.count) % flowerImages.count
    }

    private func moveToNextImage() {
        currentIndex = (currentIndex + 1) % flowerImages.count
    }

    private func navigationButton(
        title: String,
        color: Color,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .fontWeight(.semibold)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 54)
            .background(
                LinearGradient(
                    colors: [color.opacity(0.95), color],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(Capsule())
            .shadow(color: color.opacity(0.28), radius: 12, x: 0, y: 8)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ContentView()
}
