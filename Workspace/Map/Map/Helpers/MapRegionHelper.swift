//
//  MapRegionHelper.swift
//  Map
//
//  Created by electrozone on 3/31/26.
//

import MapKit

enum MapRegionHelper {
    static func region(
        for place: Place,
        currentCoordinate: CLLocationCoordinate2D? = nil
    ) -> MKCoordinateRegion {
        let centerCoordinate = coordinate(for: place, currentCoordinate: currentCoordinate)

        return MKCoordinateRegion(
            center: centerCoordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
        )
    }

    static func coordinate(
        for place: Place,
        currentCoordinate: CLLocationCoordinate2D? = nil
    ) -> CLLocationCoordinate2D {
        if place == .currentSpot, let currentCoordinate {
            return currentCoordinate
        }

        return place.coordinate
    }
}
