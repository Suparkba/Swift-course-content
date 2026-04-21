//
//  ContentView.swift
//  ServerJsonCardList
//
//  Created by electrozone on 3/31/26.
//

import SwiftUI
import SDWebImageSwiftUI // ****

struct ContentView: View {
    @State private var movies: [MovieJSON] = []
    @State private var errorMessage: String?
    private let queryModel = QueryModel()
    private let jsonURL = URL(string: "https://zeushahn.github.io/Test/ios/cards.json")

    var body: some View {
        NavigationStack {
            Group {
                if movies.isEmpty, errorMessage == nil {
                    loadingView
                } else if let errorMessage {
                    errorView(message: errorMessage)
                } else {
                    cardListView(movies)
                }
            }
            .navigationTitle("JSON Cards")
            .background(Color(uiColor: .systemGroupedBackground))
        }
        .task {
            await loadMovies()
        }
    }

    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .controlSize(.large)
            Text("카드 목록을 불러오는 중")
                .font(.headline)
            Text("서버 JSON 데이터를 확인하고 있습니다.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }

    private func cardListView(_ cards: [MovieJSON]) -> some View {
        ScrollView {
            LazyVStack(spacing: 14) {
                ForEach(cards, id: \.self) { card in
                    CardRowView(card: card)
                }
            }
            .padding(16)
        }
    }

    private func errorView(message: String) -> some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 40))
                .foregroundStyle(.orange)
            Text("데이터를 불러오지 못했습니다.")
                .font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button("다시 불러오기") {
                Task {
                    await loadMovies()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(24)
    }

    @MainActor
    private func loadMovies() async {
        guard let jsonURL else {
            errorMessage = "JSON 주소가 올바르지 않습니다."
            return
        }

        do {
            errorMessage = nil
            movies = try await queryModel.loadData(url: jsonURL)
        } catch {
            movies = []
            errorMessage = error.localizedDescription
        }
    }
}

private struct CardRowView: View {
    let card: MovieJSON

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            WebImage(url: card.imageURL) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color(uiColor: .secondarySystemFill))
                    ProgressView()
                }
            }
            .frame(width: 88, height: 88)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .top) {
                    Text(card.heading)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .lineLimit(2)

                    Spacer(minLength: 8)

                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.tertiary)
                }

                Text(card.category)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                Text(card.author)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(.background)
                .shadow(color: .black.opacity(0.06), radius: 12, x: 0, y: 4)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color.black.opacity(0.04), lineWidth: 1)
        }
    }
}

#Preview {
    ContentView()
}
