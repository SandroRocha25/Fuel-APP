import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Definições",
                systemImage: "gearshape.fill",
                description: Text("Preferências de combustível, cache e alertas.")
            )
            .navigationTitle("Definições")
        }
    }
}
