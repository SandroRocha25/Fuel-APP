import SwiftUI

struct StationsMapView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Mapa de Postos",
                systemImage: "map.fill",
                description: Text("Visualização geográfica dos postos com MapKit.")
            )
            .navigationTitle("Mapa")
        }
    }
}
