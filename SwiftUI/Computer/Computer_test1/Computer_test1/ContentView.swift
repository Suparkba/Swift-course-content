//
//  ContentView.swift
//  Computer_test1
//
//  Created by electrozone on 3/26/26.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedEmojiText = ""
    @State private var heartStreak = 0

    private let racingGirlImageURL = URL(string: "https://live.staticflickr.com/3239/2470050641_a5a549e73e_o.jpg")

    var body: some View {
        VStack {
            Spacer()

            ScrollView {
                VStack(spacing: 16) {
                    if selectedEmojiText.isEmpty {
                        Text("이모티콘을 선택해 주세요")
                            .font(.system(size: 20))
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, minHeight: 120)
                    } else {
                        Text(selectedEmojiText)
                            .font(.system(size: 28))
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity, minHeight: 120)
                            .padding(.vertical, 12)
                            .lineSpacing(4)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    if heartStreak >= 10, let racingGirlImageURL {
                        AsyncImage(url: racingGirlImageURL) { phase in
                            switch phase {
                            case .empty:
                                ProgressView()
                                    .frame(maxWidth: .infinity, minHeight: 180)
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .frame(maxWidth: 260)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            case .failure:
                                Text("이미지를 불러오지 못했습니다")
                                    .foregroundStyle(.secondary)
                            @unknown default:
                                EmptyView()
                            }
                        }
                    }
                }
            }
            .frame(maxHeight: 420)

            Spacer()

            HStack(spacing: 18) {
                emojiButton("😀")
                emojiButton("🥰")
                emojiButton("🤓")
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 32)
    }

    private func emojiButton(_ emoji: String) -> some View {
        Button {
            handleEmojiTap(emoji)
        } label: {
            Text(emoji)
                .font(.system(size: 34))
                .frame(width: 56, height: 56)
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.blue.opacity(0.7), lineWidth: 1.5)
                }
        }
        .buttonStyle(.plain)
    }

    private func handleEmojiTap(_ emoji: String) {
        if selectedEmojiText.isEmpty {
            selectedEmojiText = emoji
        } else {
            selectedEmojiText += emoji
        }

        if emoji == "🥰" {
            heartStreak += 1
        } else {
            heartStreak = 0
        }
    }
}

#Preview {
    ContentView()
}
