//
//  ContentView.swift
//  -Shadow-Tracker
//
//  Created by Ibrahim Jasim Alsalih on 2026-04-24.
//
import MapKit
import SwiftData
import SwiftUI
 
struct ContentView: View {
    private let kodnamn = ["Charlie", "Whiskey", "Alpha"]

    @Environment(\.modelContext) private var modelContext
    @Query private var zones: [DropZone]
    @State private var selectedZoneId: UUID?
    @State private var arIPlaceringslage = false
    @State private var cameraPosition = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 59.3293, longitude: 18.0686),
            span: MKCoordinateSpan(latitudeDelta: 12, longitudeDelta: 12)
        )
    )

    var selectedZone: DropZone? {
        zones.first(where: { $0.id == selectedZoneId })
    }

    private func nastaKodnamn() -> String {
        let anvandaNamn = Set(zones.map(\.codeName))

        for namn in kodnamn where !anvandaNamn.contains(namn) {
            return namn
        }

        let basnamn = kodnamn[zones.count % kodnamn.count]
        return "\(basnamn) \(zones.count + 1)"
    }

    private func laggTillZon(at coordinate: CLLocationCoordinate2D) {
        let zone = DropZone(
            codeName: nastaKodnamn(),
            intel: "Tillagd direkt pa kartan.",
            latitude: coordinate.latitude,
            longitude: coordinate.longitude
        )

        modelContext.insert(zone)
        try? modelContext.save()
        selectedZoneId = zone.id
        arIPlaceringslage = false
    }

    private func delete(for zone: DropZone) {
        modelContext.delete(zone)
        try? modelContext.save()
        selectedZoneId = nil
    }

    var body: some View {
        VStack {
            Button(arIPlaceringslage ? "Avbryt placering" : "Placera ny zon") {
                arIPlaceringslage.toggle()
            }
            .buttonStyle(.borderedProminent)
            .padding(.horizontal)
            .padding(.top)

            Text(
                arIPlaceringslage
                    ? "Tryck pa kartan for att placera markoren."
                    : "Navigera fritt i kartan. Tryck pa knappen nar du vill lagga till en zon."
            )
                .font(.subheadline)
                .padding(.horizontal)

            MapReader { proxy in
                Map(position: $cameraPosition, selection: $selectedZoneId) {
                    ForEach(zones) { zone in
                        Marker(zone.codeName, coordinate: zone.coordinate)
                            .tint(.red)
                            .tag(zone.id)
                    }
                }
                .mapStyle(.standard)
                .mapControls {
                    MapCompass()
                    MapScaleView()
                }
                .simultaneousGesture(
                    SpatialTapGesture(coordinateSpace: .local).onEnded { event in
                        guard arIPlaceringslage else { return }

                        if let coordinate = proxy.convert(event.location, from: .local) {
                            laggTillZon(at: coordinate)
                        }
                    }
                )
            }
        }
        .sheet(
            isPresented: Binding(
                get: { selectedZone != nil },
                set: {
                    if !$0 {
                        selectedZoneId = nil
                    }
                }
            )
        ) {
            if let zone = selectedZone {
                VStack(spacing: 16) {
                    Text(zone.codeName)
                        .font(.title)
                        .bold()

                    Text(zone.intel)
                    Text("Latitud: \(zone.coordinate.latitude)")
                    Text("Longitud: \(zone.coordinate.longitude)")

                    Button("Kalla hem helikoptern") {
                        delete(for: zone)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                }
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: DropZone.self, inMemory: true)
}
