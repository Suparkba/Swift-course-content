//
//  ContentView.swift
//  SQLiteImageAddress
//
//  Created by electrozone on 3/31/26.
//

import PhotosUI
import SwiftUI

struct ContentView: View {
    @StateObject private var addressDB = AddressDB()
    @State private var addresses: [Address] = []
    @State private var isPresentingForm = false
    @State private var alertMessage = ""
    @State private var isShowingResultAlert = false

    var body: some View {
        NavigationStack {
            ScrollView {
                if addresses.isEmpty {
                    ContentUnavailableView("등록된 주소록이 없습니다.", systemImage: "person.crop.rectangle.stack")
                        .padding(.top, 120)
                } else {
                    LazyVStack(spacing: 14) {
                        ForEach(addresses, id: \.id) { address in
                            NavigationLink {
                                AddressActionView(
                                    address: address,
                                    onUpdate: { id, name, phone, address, relation, image in
                                        if addressDB.updateDB(
                                            id: id,
                                            name: name,
                                            phone: phone,
                                            address: address,
                                            relation: relation,
                                            image: image
                                        ) {
                                            loadAddresses()
                                            return true
                                        }

                                        return false
                                    },
                                    onDelete: {
                                        if addressDB.deleteDB(id: address.id) {
                                            loadAddresses()
                                            return true
                                        }

                                        return false
                                    }
                                )
                            } label: {
                                AddressCardView(address: address)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("주소록")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isPresentingForm = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isPresentingForm) {
                AddressFormView(
                    onSubmit: { name, phone, address, relation, image in
                        let isSuccess = addressDB.insertDB(
                            name: name,
                            phone: phone,
                            address: address,
                            relation: relation,
                            image: image
                        )
                        if isSuccess {
                            alertMessage = "입력 되었습니다."
                        }

                        guard isSuccess else { return false }

                        loadAddresses()
                        isShowingResultAlert = true
                        return true
                    }
                )
            }
            .alert(alertMessage, isPresented: $isShowingResultAlert) {
                Button("네, 알겠습니다") { }
            }
            .onAppear {
                loadAddresses()
            }
        }
    }

    private func loadAddresses() {
        addressDB.addressList.removeAll()
        addresses = addressDB.queryDB()
    }
}

private struct AddressCardView: View {
    let address: Address

    var body: some View {
        HStack(spacing: 16) {
            Image(uiImage: address.image)
                .resizable()
                .scaledToFill()
                .frame(width: 68, height: 68)
                .clipShape(RoundedRectangle(cornerRadius: 16))

            VStack(alignment: .leading, spacing: 6) {
                Text(address.name)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(address.phone)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.08), radius: 10, y: 4)
        )
    }
}

private struct AddressFormView: View {
    let onSubmit: (String, String, String, String, UIImage) -> Bool

    @Environment(\.dismiss) private var dismiss
    @State private var name: String
    @State private var phone: String
    @State private var address: String
    @State private var relation: String
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var selectedImage: UIImage?

    init(onSubmit: @escaping (String, String, String, String, UIImage) -> Bool) {
        self.onSubmit = onSubmit
        _name = State(initialValue: "")
        _phone = State(initialValue: "")
        _address = State(initialValue: "")
        _relation = State(initialValue: "")
        _selectedImage = State(initialValue: nil)
    }

    var body: some View {
        NavigationStack {
            Form {
                AddressEditorSection(
                    name: $name,
                    phone: $phone,
                    address: $address,
                    relation: $relation,
                    selectedPhotoItem: $selectedPhotoItem,
                    selectedImage: $selectedImage
                )

                Section {
                    Button {
                        guard let selectedImage else { return }

                        if onSubmit(name, phone, address, relation, selectedImage) {
                            dismiss()
                        }
                    } label: {
                        Text("등록")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.accentColor)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .disabled(!canSubmit)
                    .opacity(canSubmit ? 1 : 0.45)
                    .listRowInsets(EdgeInsets(top: 24, leading: 20, bottom: 24, trailing: 20))
                }
            }
            .navigationTitle("주소록 입력")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("닫기") {
                        dismiss()
                    }
                }
            }
            .task(id: selectedPhotoItem) {
                guard let selectedPhotoItem else { return }

                if let data = try? await selectedPhotoItem.loadTransferable(type: Data.self),
                   let image = UIImage(data: data) {
                    selectedImage = image
                }
            }
        }
    }

    private var canSubmit: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !phone.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !address.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !relation.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        selectedImage != nil
    }

    static func makePlaceholderImage() -> UIImage {
        let configuration = UIImage.SymbolConfiguration(pointSize: 80, weight: .regular)
        let symbolImage = UIImage(systemName: "photo", withConfiguration: configuration)?
            .withTintColor(.systemGray3, renderingMode: .alwaysOriginal) ?? UIImage()

        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 180, height: 180))
        return renderer.image { context in
            UIColor.systemGray6.setFill()
            context.fill(CGRect(origin: .zero, size: CGSize(width: 180, height: 180)))

            let imageSize = symbolImage.size
            let origin = CGPoint(
                x: (180 - imageSize.width) / 2,
                y: (180 - imageSize.height) / 2
            )
            symbolImage.draw(at: origin)
        }
    }
}

private struct AddressActionView: View {
    let address: Address
    let onUpdate: (Int, String, String, String, String, UIImage) -> Bool
    let onDelete: () -> Bool

    @Environment(\.dismiss) private var dismiss
    @State private var name: String
    @State private var phone: String
    @State private var addressText: String
    @State private var relation: String
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    @State private var alertTitle = ""
    @State private var shouldDismissAfterAlert = false
    @State private var isShowingResultAlert = false

    init(
        address: Address,
        onUpdate: @escaping (Int, String, String, String, String, UIImage) -> Bool,
        onDelete: @escaping () -> Bool
    ) {
        self.address = address
        self.onUpdate = onUpdate
        self.onDelete = onDelete
        _name = State(initialValue: address.name)
        _phone = State(initialValue: address.phone)
        _addressText = State(initialValue: address.address)
        _relation = State(initialValue: address.relation)
        _selectedImage = State(initialValue: address.image)
    }

    var body: some View {
        Form {
            AddressEditorSection(
                name: $name,
                phone: $phone,
                address: $addressText,
                relation: $relation,
                selectedPhotoItem: $selectedPhotoItem,
                selectedImage: $selectedImage
            )

            Section {
                Button {
                    guard let selectedImage else { return }

                    if onUpdate(address.id, name, phone, addressText, relation, selectedImage) {
                        alertTitle = "수정되었습니다."
                        shouldDismissAfterAlert = true
                        isShowingResultAlert = true
                    }
                } label: {
                    Text("수정")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .disabled(!canSubmit)
                .opacity(canSubmit ? 1 : 0.45)

                Button {
                    if onDelete() {
                        alertTitle = "삭제 되었습니다."
                        shouldDismissAfterAlert = true
                        isShowingResultAlert = true
                    }
                } label: {
                    Text("삭제")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.red)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .listRowBackground(Color.clear)
            }
        }
        .navigationTitle("주소록 수정 및 삭제")
        .navigationBarTitleDisplayMode(.inline)
        .task(id: selectedPhotoItem) {
            guard let selectedPhotoItem else { return }

            if let data = try? await selectedPhotoItem.loadTransferable(type: Data.self),
               let image = UIImage(data: data) {
                selectedImage = image
            }
        }
        .alert(alertTitle, isPresented: $isShowingResultAlert) {
            Button("네, 알겠습니다") {
                if shouldDismissAfterAlert {
                    dismiss()
                }
            }
        }
    }

    private var canSubmit: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !phone.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !addressText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !relation.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        selectedImage != nil
    }
}

private struct AddressEditorSection: View {
    @Binding var name: String
    @Binding var phone: String
    @Binding var address: String
    @Binding var relation: String
    @Binding var selectedPhotoItem: PhotosPickerItem?
    @Binding var selectedImage: UIImage?

    var body: some View {
        Section {
            LabeledInputRow(title: "이름", text: $name)
            LabeledInputRow(title: "전화번호", text: $phone, keyboardType: .phonePad)
            LabeledInputRow(title: "주소", text: $address)
            LabeledInputRow(title: "관계", text: $relation)
        }

        Section {
            VStack(spacing: 16) {
                PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                    Text("Select an image")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }

                Image(uiImage: selectedImage ?? AddressFormView.makePlaceholderImage())
                    .resizable()
                    .scaledToFill()
                    .frame(width: 180, height: 180)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay {
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    }
            }
            .frame(maxWidth: .infinity)
            .listRowInsets(EdgeInsets(top: 24, leading: 20, bottom: 24, trailing: 20))
        }
    }
}

private struct LabeledInputRow: View {
    let title: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        HStack {
            Text("\(title):")
                .frame(width: 80, alignment: .leading)

            TextField("입력창", text: $text)
                .keyboardType(keyboardType)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
        }
    }
}

#Preview {
    ContentView()
}
