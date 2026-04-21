//
//  ContentView.swift
//  PageControl
//
//  Created by electrozone on 3/31/26.
//

import SwiftUI

struct ContentView: View {
    @State private var selection = 0

    private let flowerImages = [
        "flower_01",
        "flower_02",
        "flower_03",
        "flower_04",
        "flower_05",
        "flower_06"
    ]

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 20) {
                Spacer(minLength: 0)

                Text(flowerImages[selection])
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.primary)

                TabView(selection: $selection) {
                    ForEach(Array(flowerImages.enumerated()), id: \.offset) { index, imageName in
                        Image(imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                            .padding(.horizontal, 24)
                            .clipped()
                            .tag(index)
                    }
                }
                .frame(height: geometry.size.height * 0.68)
                .tabViewStyle(.page(indexDisplayMode: .never))

                Spacer(minLength: 0)

                HStack(spacing: 10) {
                    ForEach(flowerImages.indices, id: \.self) { index in
                        Button {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                selection = index
                            }
                        } label: {
                            Circle()
                                .fill(index == selection ? .red : Color(red: 0.92, green: 0.97, blue: 0.72))
                                .frame(width: 10, height: 10)
                                .scaleEffect(index == selection ? 1.15 : 1.0)
                                .animation(.easeInOut(duration: 0.2), value: selection)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.bottom, 12)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.top, 32)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.98, green: 0.97, blue: 0.92),
                        Color.white
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
        }
    }
}

#Preview {
    ContentView()
}
