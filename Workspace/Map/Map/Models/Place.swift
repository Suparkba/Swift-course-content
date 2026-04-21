//
//  Place.swift
//  Map
//
//  Created by electrozone on 3/31/26.
//

import MapKit

enum Place: String, CaseIterable, Identifiable {
    case seodaemunPrisonHistoryHall
    case doolyMuseum
    case currentSpot

    var id: String { rawValue }

    var title: String {
        switch self {
        case .seodaemunPrisonHistoryHall:
            return "서대문 형무소 역사관"
        case .doolyMuseum:
            return "둘리뮤지엄"
        case .currentSpot:
            return "현재위치"
        }
    }

    var coordinate: CLLocationCoordinate2D {
        switch self {
        case .seodaemunPrisonHistoryHall:
            return CLLocationCoordinate2D(latitude: 37.5744, longitude: 126.9568)
        case .doolyMuseum:
            return CLLocationCoordinate2D(latitude: 37.6524, longitude: 127.0276)
        case .currentSpot:
            return CLLocationCoordinate2D(latitude: 37.4979, longitude: 127.0276)
        }
    }
}
