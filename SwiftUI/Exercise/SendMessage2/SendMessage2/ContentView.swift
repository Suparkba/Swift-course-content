//
//  ContentView.swift
//  SendMessage2
//
//  Created by electrozone on 3/27/26.
//

import SwiftUI

struct ContentView: View {
    @State private var messageText = ""
    @State private var sentMessages: [String] = []
    @State private var isKeyboardVisible = false
    @FocusState private var isMessageFieldFocused: Bool

    private let emojis = ["😀", "🎉", "❤️"]

    var body: some View {
        GeometryReader { geometry in
            VStack(alignment: .leading, spacing: 16) {
                Text("보낸내용")
                    .font(.title2)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .center)

                ScrollView {
                    VStack(alignment: .leading, spacing: 8) {
                        if sentMessages.isEmpty {
                            Text("아직 보낸 내용이 없습니다.")
                                .foregroundStyle(.secondary)
                        } else {
                            ForEach(sentMessages.indices, id: \.self) { index in
                                Text(sentMessages[index])
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .padding()
                }
                .frame(maxWidth: .infinity)
                .frame(height: messageBoxHeight(for: geometry.size.height), alignment: .topLeading)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray, lineWidth: 2.5)
                )

                Text("메세지")
                    .font(.headline)

                TextField("메세지를 입력하세요", text: $messageText)
                    .textFieldStyle(.roundedBorder)
                    .focused($isMessageFieldFocused)

                HStack(spacing: 24) {
                    Spacer()

                    Button("보내기") {
                        sendMessage()
                    }
                    .foregroundStyle(.blue)
                    .disabled(messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

                    HStack(spacing: 14) {
                        ForEach(emojis, id: \.self) { emoji in
                            Button(emoji) {
                                messageText += emoji
                                isMessageFieldFocused = true
                            }
                            .font(.title3)
                        }
                    }

                    Spacer()
                }
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .contentShape(Rectangle())
            .onTapGesture {
                isMessageFieldFocused = false
            }
            .animation(.easeInOut(duration: 0.2), value: isKeyboardVisible)
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)) { _ in
                isKeyboardVisible = true
            }
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)) { _ in
                isKeyboardVisible = false
            }
        }
    }

    private func sendMessage() {
        let trimmedMessage = messageText.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedMessage.isEmpty else { return }

        sentMessages.append(trimmedMessage)
        messageText = ""
        isMessageFieldFocused = false
    }

    private func messageBoxHeight(for screenHeight: CGFloat) -> CGFloat {
        if isKeyboardVisible {
            return 250
        }

        return max(250, screenHeight * 0.48)
    }
}

#Preview {
    ContentView()
}
