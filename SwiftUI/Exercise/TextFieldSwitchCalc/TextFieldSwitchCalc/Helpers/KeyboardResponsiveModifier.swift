//
//  KeyboardResponsiveModifier.swift
//  TextFieldSwitchCalc
//
//  Created by electrozone on 3/27/26.
//

import SwiftUI
import UIKit

struct KeyboardResponsiveModifier: ViewModifier {
    @State private var keyboardHeight: CGFloat = 0

    func body(content: Content) -> some View {
        content
            .safeAreaInset(edge: .bottom) {
                Color.clear
                    .frame(height: keyboardHeight)
            }
            .animation(.easeOut(duration: 0.25), value: keyboardHeight)
            .task {
                for await notification in NotificationCenter.default.notifications(named: UIResponder.keyboardWillChangeFrameNotification) {
                    updateKeyboardHeight(with: notification)
                }
            }
            .task {
                for await _ in NotificationCenter.default.notifications(named: UIResponder.keyboardWillHideNotification) {
                    keyboardHeight = 0
                }
            }
    }

    private func updateKeyboardHeight(with notification: Notification) {
        guard
            let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect,
            let activeWindowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
            let activeWindow = activeWindowScene.windows.first
        else {
            return
        }

        let screenHeight = activeWindowScene.screen.bounds.height
        guard keyboardFrame.minY < screenHeight else {
            keyboardHeight = 0
            return
        }

        let safeAreaBottomInset = activeWindow.safeAreaInsets.bottom
        keyboardHeight = max(0, keyboardFrame.height - safeAreaBottomInset)
    }
}

extension View {
    func keyboardResponsive() -> some View {
        modifier(KeyboardResponsiveModifier())
    }
}
