//
//  ContentView.swift
//  RealmImageAddress
//
//  Created by electrozone on 3/31/26.
//

import PhotosUI
import Realm
import RealmSwift
import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = RealmViewModel()
    @State private var editorMode: EditorMode?

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.cards) { card in
                    Button {
                        editorMode = .edit(card)
                    } label: {
                        AddressCardRow(card: card)
                    }
                    .buttonStyle(.plain)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                    .swipeActions {
                        Button(role: .destructive) {
                            viewModel.deleteCard(card)
                        } label: {
                            Label("삭제", systemImage: "trash")
                        }
                    }
                }
            }
            .listStyle(.plain)
            .overlay {
                if viewModel.cards.isEmpty {
                    ContentUnavailableView(
                        "등록된 주소록이 없습니다",
                        systemImage: "person.crop.rectangle.stack",
                        description: Text("오른쪽 상단 플러스 버튼으로 새 카드를 추가하세요.")
                    )
                }
            }
            .navigationTitle("주소록")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        editorMode = .add
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(item: $editorMode) { mode in
                AddressCardEditor(mode: mode) { payload in
                    switch mode {
                    case .add:
                        viewModel.addCard(
                            name: payload.name,
                            phoneNumber: payload.phoneNumber,
                            address: payload.address,
                            relation: payload.relation,
                            imageData: payload.imageData
                        )
                    case .edit(let card):
                        viewModel.updateCard(
                            card,
                            name: payload.name,
                            phoneNumber: payload.phoneNumber,
                            address: payload.address,
                            relation: payload.relation,
                            imageData: payload.imageData
                        )
                    }
                }
            }
        }
    }
}

private struct AddressCardRow: View {
    let card: AddressCard

    var body: some View {
        HStack(spacing: 14) {
            Group {
                if let imageData = card.imageData,
                   let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                } else {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color(.secondarySystemBackground))
                        .overlay {
                            Image(systemName: "photo")
                                .font(.title2)
                                .foregroundStyle(.secondary)
                        }
                }
            }
            .frame(width: 84, height: 84)
            .clipShape(RoundedRectangle(cornerRadius: 18))

            VStack(alignment: .leading, spacing: 6) {
                Text(card.name)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(card.phoneNumber)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.06), radius: 10, y: 4)
        )
    }
}

private struct AddressCardEditor: View {
    @Environment(\.dismiss) private var dismiss

    let mode: EditorMode
    let onSubmit: (AddressCardPayload) -> Void

    @State private var name: String
    @State private var phoneNumber: String
    @State private var address: String
    @State private var relation: String
    @State private var imageData: Data?
    @State private var selectedItem: PhotosPickerItem?

    init(mode: EditorMode, onSubmit: @escaping (AddressCardPayload) -> Void) {
        self.mode = mode
        self.onSubmit = onSubmit

        switch mode {
        case .add:
            _name = State(initialValue: "")
            _phoneNumber = State(initialValue: "")
            _address = State(initialValue: "")
            _relation = State(initialValue: "")
            _imageData = State(initialValue: nil)
        case .edit(let card):
            _name = State(initialValue: card.name)
            _phoneNumber = State(initialValue: card.phoneNumber)
            _address = State(initialValue: card.address)
            _relation = State(initialValue: card.relation)
            _imageData = State(initialValue: card.imageData)
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("주소록 입력") {
                    HStack {
                        Text("이름:")
                        TextField("이름", text: $name)
                            .multilineTextAlignment(.trailing)
                    }

                    HStack {
                        Text("전화번호:")
                        TextField("전화번호", text: $phoneNumber)
                            .keyboardType(.phonePad)
                            .multilineTextAlignment(.trailing)
                    }

                    HStack {
                        Text("주소:")
                        TextField("주소", text: $address)
                            .multilineTextAlignment(.trailing)
                    }

                    HStack {
                        Text("관계:")
                        TextField("관계", text: $relation)
                            .multilineTextAlignment(.trailing)
                    }
                }

                Section {
                    VStack(spacing: 16) {
                        imagePreview

                        PhotosPicker(selection: $selectedItem, matching: .images, photoLibrary: .shared()) {
                            Label("Select an Image", systemImage: "photo.on.rectangle")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.bordered)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }

                Section {
                    Button(mode.buttonTitle) {
                        onSubmit(
                            AddressCardPayload(
                                name: name.trimmingCharacters(in: .whitespacesAndNewlines),
                                phoneNumber: phoneNumber.trimmingCharacters(in: .whitespacesAndNewlines),
                                address: address.trimmingCharacters(in: .whitespacesAndNewlines),
                                relation: relation.trimmingCharacters(in: .whitespacesAndNewlines),
                                imageData: imageData
                            )
                        )
                        dismiss()
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .disabled(!isFormValid)
                }
            }
            .navigationTitle(mode.navigationTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("취소") {
                        dismiss()
                    }
                }
            }
            .task(id: selectedItem) {
                guard let selectedItem else { return }
                imageData = try? await selectedItem.loadTransferable(type: Data.self)
            }
        }
    }

    private var imagePreview: some View {
        Group {
            if let imageData,
               let uiImage = UIImage(data: imageData) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .padding(28)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(width: 160, height: 160)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }

    private var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !phoneNumber.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !address.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !relation.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}

private struct AddressCardPayload {
    let name: String
    let phoneNumber: String
    let address: String
    let relation: String
    let imageData: Data?
}

private enum EditorMode: Identifiable {
    case add
    case edit(AddressCard)

    var id: String {
        switch self {
        case .add:
            return "add"
        case .edit(let card):
            return card.id.stringValue
        }
    }

    var navigationTitle: String {
        switch self {
        case .add:
            return "주소록 입력"
        case .edit:
            return "주소록 수정"
        }
    }

    var buttonTitle: String {
        switch self {
        case .add:
            return "등록"
        case .edit:
            return "수정"
        }
    }
}

#Preview {
    ContentView()
}
