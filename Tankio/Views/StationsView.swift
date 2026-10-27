import SwiftUI

struct StationsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Pesquisa de Postos",
                systemImage: "fuelpump.fill",
                description: Text("A listagem e pesquisa de postos será apresentada aqui.")
            )
            .navigationTitle("Postos")
        }
    }
}
