import SwiftUI

struct FavoritesView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Sem Favoritos",
                systemImage: "star.fill",
                description: Text("Os teus postos guardados aparecerão aqui.")
            )
            .navigationTitle("Favoritos")
        }
    }
}
