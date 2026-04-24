import MapKit
import SwiftUI

struct ContentView: View {
    
    @State private var selectedZoneId: UUID?
    let zones = DropZone.dummyData
    
    // computed property (OK att ha kvar)
    var selectedZone: DropZone? {
        zones.first(where: { $0.id == selectedZoneId })
    }
    
    var body: some View {
        VStack {
            
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            
            Map(selection: $selectedZoneId) {
                ForEach(zones) { zone in
                    Marker(zone.codeName, coordinate: zone.coordinate)
                        .tint(.red)
                        .tag(zone.id)
                }
            }
        }
        .sheet(isPresented: Binding(
            get: { selectedZone != nil },
            set: { if !$0 { selectedZoneId = nil } }
        )) {
            if let zone = selectedZone {
                VStack(spacing: 16) {
                    Text(zone.codeName)
                        .font(.title)
                        .bold()
                    
                    Text("Lat: \(zone.coordinate.latitude)")
                    Text("Long: \(zone.coordinate.longitude)")
                }
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
