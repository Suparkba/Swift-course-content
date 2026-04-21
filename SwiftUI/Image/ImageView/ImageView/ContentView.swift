//
//  ContentView.swift
//  ImageView
//
//  Created by electrozone on 3/27/26.
//

import SwiftUI

struct ContentView: View {
    @State var lampWidth: [CGFloat] = [320.0, 130.0]
    @State var lampHeight: [CGFloat] = [500.0, 200.0]
    @State var imageLamp: [String] = ["KakaoTalk_Photo_2026-03-27-12-22-45 1", "KakaoTalk_Photo_2026-03-27-12-22-45 2"]
    @State var imageLargeSmallSeq: Int = 0
    @State var toggleStatus: Bool = true
    
    
    
    var body: some View {
        VStack {
            Image(toggleStatus ? imageLamp[0] : imageLamp[1])
                .resizable()
                .frame(width: lampWidth[imageLargeSmallSeq], height:
                lampHeight[imageLargeSmallSeq])
                .fixedSize()
                .padding(.bottom, 100)
                .frame(width: 400, height: 550)
            
            HStack(content: {
                VStack {
                    Text("전구 확대")
                    
                    Toggle("", isOn: Binding(
                        get: { imageLargeSmallSeq == 1 },
                        set: { isSmall in
                            if isSmall {
                                imageLargeSmallSeq = 1
                            } else {
                                imageLargeSmallSeq = 0
                            }
                        }
                    ))
                    .labelsHidden()
                }
                .padding(.trailing, 50)
                
                VStack {
                    Text("전구 스위치")
                    
                    Toggle("", isOn: $toggleStatus)
                        .labelsHidden()
                }
            })
        }
        .padding()
    } // body
    
}

#Preview {
    ContentView()
}
