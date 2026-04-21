//
//  AddView.swift
//  Table
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

struct AddView: View {
    @Binding var todoLists: [TodoList]
    @State var newItem: String = ""
    @State private var selectedImageFile: String = "pencil"
    @FocusState var isTextFieldFocused: Bool
    @Environment(\.dismiss) var dismiss
    
    private let imageOptions = ["pencil", "clock", "cart"]
    
    var body: some View {
        VStack(content: {
            HStack {
                Image(selectedImageFile)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 70, height: 70)
                    .cornerRadius(8)
                
                Picker("이미지 선택", selection: $selectedImageFile) {
                    ForEach(imageOptions, id: \.self) { imageName in
                        Image(imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 36, height: 36)
                            .tag(imageName)
                    }
                }
                .pickerStyle(.wheel)
                .frame(width: 160, height: 100)
            }
            .padding(.horizontal)
            
            HStack(content: {
                Text("항목 :")
                
                TextField("", text: $newItem)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 200)
                    .multilineTextAlignment(.leading)
                    .keyboardType(.default)
                    .focused($isTextFieldFocused)
            })
            .padding()
            
            Button("Add", action: {
                todoLists.append(TodoList(items: newItem, itemsImageFile: selectedImageFile))
                newItem = ""
                selectedImageFile = "pencil"
                isTextFieldFocused = false
                dismiss()
            })
        })
        .navigationTitle("Add View")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    AddView(todoLists: .constant([]))
}
