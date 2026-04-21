//
//  PhotoPickerView.swift
//  PhotoLibrary
//
//  Created by electrozone on 3/31/26.
//

import PhotosUI
import SwiftUI

struct PhotoPickerView: View {
    @State private var viewModel = PhotoPickerViewModel()
    @State private var selectedItem: PhotosPickerItem?

    var body: some View {
        VStack(spacing: 24) {
            PhotosPicker(selection: $selectedItem, matching: .images) {
                Text("Select an image")
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundStyle(.blue)
            }

            if let selectedImage = viewModel.selectedImage {
                Image(uiImage: selectedImage)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            } else {
                Spacer()
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .task(id: selectedItem) {
            guard let selectedItem else {
                viewModel.updateSelectedImage(from: nil)
                return
            }

            let imageData = try? await selectedItem.loadTransferable(type: Data.self)
            viewModel.updateSelectedImage(from: imageData)
        }
    }
}

#Preview {
    PhotoPickerView()
}
