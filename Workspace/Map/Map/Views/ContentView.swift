//
//  ContentView.swift
//  Map
//
//  Created by electrozone on 3/31/26.
//

import MapKit
import SwiftUI

struct ContentView: View {
    @State private var locationManager = LocationManager()
    @State private var selectedPlace: Place = .currentSpot
    @State private var cameraPosition: MapCameraPosition = .region(MapRegionHelper.region(for: .currentSpot))

    var body: some View {
        VStack(spacing: 16) {
            Text("map")
                .font(.title.bold())
                .frame(maxWidth: .infinity, alignment: .center)

            Picker("장소 선택", selection: $selectedPlace) {
                ForEach(Place.allCases) { place in
                    Text(place.title).tag(place)
                }
            }
            .pickerStyle(.segmented)

            Map(position: $cameraPosition) {
                if selectedPlace == .currentSpot {
                    UserAnnotation()
                } else {
                    Marker(selectedPlace.title, coordinate: selectedPlace.coordinate)
                }
            }
            .mapStyle(.standard)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .onAppear {
                locationManager.requestLocationPermission()
            }
            .onChange(of: selectedPlace) { _, newValue in
                updateCamera(for: newValue)
            }
            .onChange(of: locationManager.locationUpdateID) { _, _ in
                guard selectedPlace == .currentSpot else { return }
                updateCamera(for: .currentSpot)
            }
        }
        .padding()
    }

    private func updateCamera(for place: Place) {
        cameraPosition = .region(
            MapRegionHelper.region(
                for: place,
                currentCoordinate: locationManager.currentCoordinate
            )
        )
    }
}

#Preview {
    ContentView()
}
