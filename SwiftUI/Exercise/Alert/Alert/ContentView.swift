//
//  ContentView.swift
//  Alert
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

struct ContentView: View {
    @State private var viewState = LampViewState()

    private var isShowingAlert: Binding<Bool> {
        Binding(
            get: { viewState.activeAlert != nil },
            set: { isPresented in
                if !isPresented {
                    viewState.dismissAlert()
                }
            }
        )
    }

    var body: some View {
        VStack {
            Text("Alert")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top, 24)

            Spacer()

            LampImageView(lampStatus: viewState.lampStatus)

            Spacer()

            LampControlButtons(
                onTap: { viewState.handleTurnOnTap() },
                offTap: { viewState.handleTurnOffTap() },
                removeTap: { viewState.handleRemoveTap() }
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .alert(
            viewState.activeAlert?.title ?? "",
            isPresented: isShowingAlert,
            presenting: viewState.activeAlert
        ) { alert in
            switch alert {
            case .alreadyOn:
                Button("네, 알겠습니다", role: .cancel) {
                    viewState.dismissAlert()
                }
            case .turnOff:
                Button("아니오", role: .cancel) {
                    viewState.dismissAlert()
                }
                Button("네") {
                    viewState.confirmTurnOff()
                }
            case .remove:
                Button("아니오, 끕니다") {
                    viewState.chooseTurnOffInsteadOfRemove()
                }
                Button("아니오, 켭니다") {
                    viewState.chooseTurnOnInsteadOfRemove()
                }
                Button("네, 제거합니다", role: .destructive) {
                    viewState.confirmRemove()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
