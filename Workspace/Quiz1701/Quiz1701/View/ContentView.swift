//
//  ContentView.swift
//  Quiz1701
//
//  Created by electrozone on 3/30/26.
//

import SwiftUI

struct ContentView: View {
    @State private var animals = Animal.all

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Animal Archive")
                            .font(.system(.largeTitle, design: .serif, weight: .bold))
                            .foregroundStyle(.white)

                        Text("사진을 눌러 상세 정보를 보고, 스와이프로 목록을 정리하세요.")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.82))

                        Text("\(animals.count) ANIMALS")
                            .font(.caption.weight(.bold))
                            .kerning(1.2)
                            .foregroundStyle(Color(red: 1.0, green: 0.93, blue: 0.73))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(.white.opacity(0.14))
                            .clipShape(Capsule())
                    }
                    .padding(24)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        LinearGradient(
                            colors: [
                                Color(red: 0.15, green: 0.24, blue: 0.38),
                                Color(red: 0.79, green: 0.43, blue: 0.28)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 28))
                    .overlay(alignment: .topTrailing) {
                        Circle()
                            .fill(.white.opacity(0.12))
                            .frame(width: 140, height: 140)
                            .offset(x: 36, y: -44)
                    }
                    .listRowInsets(EdgeInsets(top: 12, leading: 20, bottom: 18, trailing: 20))
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                }

                ForEach(animals) { animal in
                    NavigationLink {
                        AnimalDetailView(animal: animal)
                    } label: {
                        AnimalRowView(animal: animal)
                    }
                    .listRowInsets(EdgeInsets(top: 10, leading: 20, bottom: 10, trailing: 20))
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                }
                .onDelete(perform: deleteAnimals)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.96, green: 0.93, blue: 0.88),
                        Color(red: 0.98, green: 0.97, blue: 0.95)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Main View")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                EditButton()
            }
        }
    }

    private func deleteAnimals(at offsets: IndexSet) {
        animals.remove(atOffsets: offsets)
    }
}

private struct AnimalRowView: View {
    let animal: Animal

    var body: some View {
        HStack(spacing: 16) {
            Image(animal.name.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 78, height: 78)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 22))
                .overlay {
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(.white.opacity(0.8), lineWidth: 2)
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(animal.name.displayName)
                    .font(.system(.title3, design: .rounded, weight: .bold))
                    .foregroundStyle(Color(red: 0.14, green: 0.16, blue: 0.19))

                HStack(spacing: 8) {
                    RowBadge(title: animal.category.rawValue)
                    RowBadge(title: animal.flightAbility.rawValue)
                }
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.footnote.weight(.bold))
                .foregroundStyle(Color(red: 0.62, green: 0.46, blue: 0.30))
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 28)
                .fill(.white.opacity(0.9))
        )
        .overlay {
            RoundedRectangle(cornerRadius: 28)
                .stroke(Color(red: 0.86, green: 0.79, blue: 0.70), lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.06), radius: 14, x: 0, y: 8)
    }
}

private struct AnimalDetailView: View {
    let animal: Animal

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.97, green: 0.94, blue: 0.90),
                    Color(red: 0.92, green: 0.89, blue: 0.82)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    ZStack(alignment: .bottomLeading) {
                        RoundedRectangle(cornerRadius: 36)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.18, green: 0.29, blue: 0.40),
                                        Color(red: 0.66, green: 0.44, blue: 0.26)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(height: 340)

                        Circle()
                            .fill(.white.opacity(0.12))
                            .frame(width: 180, height: 180)
                            .offset(x: 180, y: -90)

                        VStack(alignment: .leading, spacing: 18) {
                            Image(animal.name.imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity, maxHeight: 210)

                            VStack(alignment: .leading, spacing: 6) {
                                Text(animal.name.displayName)
                                    .font(.system(.largeTitle, design: .serif, weight: .bold))
                                    .foregroundStyle(.white)

                                Text("ANIMAL PROFILE")
                                    .font(.caption.weight(.bold))
                                    .kerning(1.4)
                                    .foregroundStyle(.white.opacity(0.75))
                            }
                        }
                        .padding(24)
                    }

                    VStack(alignment: .leading, spacing: 16) {
                        Text("기본 정보")
                            .font(.system(.title3, design: .rounded, weight: .bold))
                            .foregroundStyle(Color(red: 0.16, green: 0.18, blue: 0.20))

                        DetailRow(title: "이 동물의 이름", value: animal.name.displayName)
                        DetailRow(title: "분류", value: animal.category.rawValue)
                        DetailRow(title: "비행 여부", value: animal.flightAbility.rawValue)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(22)
                    .background(.white.opacity(0.88))
                    .clipShape(RoundedRectangle(cornerRadius: 30))
                    .overlay {
                        RoundedRectangle(cornerRadius: 30)
                            .stroke(Color.white.opacity(0.75), lineWidth: 1.2)
                    }
                    .shadow(color: .black.opacity(0.05), radius: 18, x: 0, y: 10)
                }
                .padding(20)
            }
        }
        .navigationTitle(animal.name.displayName)
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct DetailRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .textCase(.uppercase)

                Text(value)
                    .font(.system(.title3, design: .rounded, weight: .bold))
                    .foregroundStyle(Color(red: 0.14, green: 0.16, blue: 0.19))
            }

            Spacer()

            Image(systemName: "leaf.fill")
                .font(.title3)
                .foregroundStyle(Color(red: 0.74, green: 0.50, blue: 0.28))
        }
        .padding(18)
        .background(Color(red: 0.98, green: 0.96, blue: 0.92))
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }
}

private struct RowBadge: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.caption.weight(.semibold))
            .foregroundStyle(Color(red: 0.46, green: 0.35, blue: 0.24))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color(red: 0.95, green: 0.89, blue: 0.80))
            .clipShape(Capsule())
    }
}

#Preview {
    ContentView()
}
