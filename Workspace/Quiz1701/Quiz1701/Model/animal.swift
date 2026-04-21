//
//  animal.swift
//  Quiz1701
//
//  Created by electrozone on 3/30/26.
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

    var imageName: String {
        rawValue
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
    let category: AnimalCategory
    let flightAbility: FlightAbility

    var id: String { name.id }
}

extension Animal {
    static let all: [Animal] = [
        Animal(name: .dog, category: .mammal, flightAbility: .cannotFly),
        Animal(name: .cat, category: .mammal, flightAbility: .cannotFly),
        Animal(name: .cow, category: .mammal, flightAbility: .cannotFly),
        Animal(name: .fox, category: .mammal, flightAbility: .cannotFly),
        Animal(name: .monkey, category: .mammal, flightAbility: .cannotFly),
        Animal(name: .pig, category: .mammal, flightAbility: .cannotFly),
        Animal(name: .wolf, category: .mammal, flightAbility: .cannotFly),
        Animal(name: .bee, category: .insect, flightAbility: .canFly)
    ]
}
