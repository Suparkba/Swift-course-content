//
//  ContentView.swift
//  PickerView
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

struct ContentView: View {
    let imageFileName = ["w1","w2","w3","w4","w5","w6","w7","w8","w9","w10"]
    @State var selectedImage = 0
    
    
    // 가능하면 let이 메모리를 적게차지함
    var body: some View {
        VStack {
            Text("Picker로 이미지 선택")
                .bold()
            
            Picker("", selection: $selectedImage, content: {
                ForEach(0..<imageFileName.count, id: \.self, content: {index in
                      // Picker에 Image
                    Image(imageFileName[index])
                        .resizable()
                        .frame(width: 50, height: 20)
                        .scaledToFit()
//                    // Picker에 String
//                    Text("\(imageFileName[index]).jpg")
                })
            })
            .pickerStyle(.wheel)
            .padding()
            
            Text("Selected Item : \(imageFileName[selectedImage]).jpg")
            
            Image(imageFileName[selectedImage])
                .resizable()
                .frame(width: 350, height: 200)
                .scaledToFit() //내가 정한 사이즈에 꽉채우는
                .clipShape(.rect(cornerRadius: 15))
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
