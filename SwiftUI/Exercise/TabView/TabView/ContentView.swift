//
//  ContentView.swift
//  TabView
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            FirstPage()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("House")
                }

            SecondPage()
                .tabItem {
                    Image(systemName: "car.fill")
                    Text("Car")
                }

            ThirdPage()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Person")
                }
        }
    }
}

#Preview {
    ContentView()
}
