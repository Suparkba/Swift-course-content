//
//  Animal.swift
//  CollectionView_multi
//
//  Created by electrozone on 3/31/26.
//

import Foundation

enum AnimalName: String, CaseIterable, Identifiable {
    case dog
    case cat
    case cow
    case fox
    case monkey
    case pig
    case wolf
    case bee

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .dog:
            return "강아지"
        case .cat:
            return "고양이"
        case .cow:
            return "소"
        case .fox:
            return "여우"
        case .monkey:
            return "원숭이"
        case .pig:
            return "돼지"
        case .wolf:
            return "늑대"
        case .bee:
            return "벌"
        }
    }

}

enum AnimalCategory: String {
    case mammal = "포유류"
    case reptile = "파충류"
    case insect = "곤충"
}

enum FlightAbility: String {
    case canFly = "날 수 있습니다"
    case cannotFly = "날 수 없습니다"
}

struct Animal: Identifiable {
    let name: AnimalName
    let imageName: String
    let category: AnimalCategory
    let flightAbility: FlightAbility

    var id: String { imageName }
}

extension Animal {
    static let all: [Animal] = [
        Animal(name: .dog, imageName: "dog", category: .mammal, flightAbility: .cannotFly),
        Animal(name: .dog, imageName: "스크린샷 2026-03-31 오전 11.22.18", category: .mammal, flightAbility: .cannotFly),
        Animal(name: .cat, imageName: "cat", category: .mammal, flightAbility: .cannotFly),
        Animal(name: .cow, imageName: "cow", category: .mammal, flightAbility: .cannotFly),
        Animal(name: .fox, imageName: "fox", category: .mammal, flightAbility: .cannotFly),
        Animal(name: .monkey, imageName: "monkey", category: .mammal, flightAbility: .cannotFly),
        Animal(name: .pig, imageName: "pig", category: .mammal, flightAbility: .cannotFly),
        Animal(name: .wolf, imageName: "wolf", category: .mammal, flightAbility: .cannotFly),
        Animal(name: .bee, imageName: "bee", category: .insect, flightAbility: .canFly)
    ]
}
