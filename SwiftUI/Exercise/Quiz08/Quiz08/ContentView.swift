//
//  ContentView.swift
//  Quiz08
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

struct ContentView: View {
    private let imageList: [ImageItem] = (1...6).map {
        ImageItem(name: String(format: "flower_%02d", $0))
    }

    var body: some View {
        ImageLoopView(imageList: imageList)
    }
}

#Preview {
    ContentView()
}
