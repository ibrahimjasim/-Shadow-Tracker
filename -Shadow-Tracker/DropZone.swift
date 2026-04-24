//
//  DropZone.swift
//  -Shadow-Tracker
//
//  Created by Mikael Engvall on 2026-04-24.
//

import Foundation
import MapKit
import SwiftData

@Model
final class DropZone {
    var id: UUID
    var codeName: String
    var intel: String
    var latitude: Double
    var longitude: Double

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    init(codeName: String, intel: String, latitude: Double, longitude: Double) {
        self.id = UUID()
        self.codeName = codeName
        self.intel = intel
        self.latitude = latitude
        self.longitude = longitude
    }
}
