//
//  ContentView.swift
//  CollectionView_Label
//
//  Created by electrozone on 3/31/26.
//

import SwiftUI

struct ContentView: View {
    
    @State var dataArray: [String] = ["유비", "관우","장비","조조","여포","동탁","초선","손견"]
    private let verticalColumns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 3)
    private let horizontalRows = [GridItem(.flexible())]
    
    var body: some View {
        NavigationView(content: {
            ScrollView(content: {
                VStack(alignment: .leading, spacing: 20) {
                    LazyVGrid(columns: verticalColumns, spacing: 10, content: {
                        ForEach(dataArray, id: \.self, content: { item in
                            NavigationLink(destination: DetailView(heroName: item),label: {
                                Text(item)
                                    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 100)
                                    .background(.blue)
                                    .foregroundStyle(.white)
                                    .clipShape(.buttonBorder)
                            })
                        })
                    })
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        LazyHGrid(rows: horizontalRows, spacing: 10) {
                            ForEach(dataArray, id: \.self) { item in
                                NavigationLink(destination: DetailView(heroName: item)) {
                                    Text(item)
                                        .frame(width: 100, height: 100)
                                        .background(.green)
                                        .foregroundStyle(.white)
                                        .clipShape(.buttonBorder)
                                }
                            }
                        }
                        .frame(height: 100)
                        .padding(.horizontal)
                    }
                }
                .padding()//count 숫자는 가로로 몇칸인지확인
            })
            .navigationTitle("삼국지 인물")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(content: {
                ToolbarItem(placement: .topBarTrailing, content: {
                    NavigationLink(destination: AddView(dataArray: $dataArray), label: {
                        Image(systemName: "plus")
                    } )
                })
            })
        })
    }
}

#Preview {
    ContentView()
}
