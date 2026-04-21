//
//  AnimalDetailView.swift
//  CollectionView_multi
//
//  Created by electrozone on 3/31/26.
//

import SwiftUI

struct AnimalDetailView: View {
    let animal: Animal

    var body: some View {
        VStack(spacing: 24) {
            Image(animal.imageName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 240)
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .shadow(color: .black.opacity(0.12), radius: 10, y: 6)

            Text(detailText)
                .font(.title3)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .lineSpacing(8)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(.systemBlue).opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 20))

            Spacer()
        }
        .padding(24)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(animal.name.displayName)
                    .font(.headline.weight(.bold))
            }
        }
    }

    private var detailText: String {
        "동물의 이름은 \(animal.name.displayName)이며 분류는 \(animal.category.rawValue)이며 \(animal.flightAbility.rawValue)."
    }
}

#Preview {
    NavigationStack {
        AnimalDetailView(animal: Animal.all[0])
    }
}
