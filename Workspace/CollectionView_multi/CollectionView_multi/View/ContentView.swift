//
//  ContentView.swift
//  CollectionView_multi
//
//  Created by electrozone on 3/31/26.
//

import SwiftUI

struct ContentView: View {
    private let columns = [
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible(), spacing: 20)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 24) {
                    ForEach(Animal.all) { animal in
                        NavigationLink {
                            AnimalDetailView(animal: animal)
                        } label: {
                            AnimalCardView(animal: animal)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("동물 컬렉션")
                        .font(.title3.weight(.bold))
                }
            }
        }
    }
}

private struct AnimalCardView: View {
    let animal: Animal

    var body: some View {
        VStack(spacing: 12) {
            Image(animal.imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 120)
                .frame(maxWidth: .infinity)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 18))

            Text(animal.name.displayName)
                .font(.headline)
                .foregroundStyle(.blue)
        }
    }
}

#Preview {
    ContentView()
}
