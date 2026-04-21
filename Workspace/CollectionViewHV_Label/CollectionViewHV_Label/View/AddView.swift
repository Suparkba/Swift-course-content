//
//  AddView.swift
//  CollectionView_Label
//
//  Created by electrozone on 3/31/26.
//

import SwiftUI

struct AddView: View {
    
    @Binding var dataArray: [String]
    @FocusState var isTextFieldFocued: Bool
    @State var newItem: String = ""
    @Environment(\.dismiss) var dismiss
    
    private var trimmedNewItem: String {
        newItem.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    private var isDuplicateName: Bool {
        dataArray.contains(trimmedNewItem)
    }
    
    private var canAddItem: Bool {
        !trimmedNewItem.isEmpty && !isDuplicateName
    }
    
    var body: some View {
        VStack(content: {
            HStack(content: {
                Text("인물")
                
                TextField("", text: $newItem)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 200)
                    .multilineTextAlignment(.leading)
                    .keyboardType(.default)
                    .focused($isTextFieldFocued)
            })
            .padding()
            
            if isDuplicateName {
                Text("이미 등록된 이름입니다.")
                    .font(.caption)
                    .foregroundStyle(.red)
            }
            
            Button("추가", action: {
                dataArray.append(trimmedNewItem)
                newItem = ""
                isTextFieldFocued = false
                dismiss()
            })
            .disabled(!canAddItem)
        })
        .navigationTitle("인물 추가")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    AddView(dataArray: .constant([]))
}
