import SwiftUI

struct HomeView: View {
    @AppStorage("userName") private var userName = ""
    @AppStorage("preferredFuel") private var preferredFuel = "Gasóleo simples"
    @AppStorage("userLocation") private var userLocation = ""

    var body: some View {
        NavigationStack {
            List {
                VStack(alignment: .leading) {
                    Text("Mais barato perto de ti")
                        .font(.headline)
                    Text("\(preferredFuel) · \(userLocation)")
                    Text("1,599 €/L")
                        .font(.largeTitle)
                    Text("Melhor preço entre os postos encontrados")
                        .foregroundStyle(.secondary)
                }

                VStack(alignment: .leading) {
                    Text("Acessos rápidos")
                        .font(.headline)
                    Label("Abrir mapa", systemImage: "map")
                    Label("Comparar postos", systemImage: "arrow.left.arrow.right")
                }

                VStack(alignment: .leading) {
                    Text("Preço médio diário nacional · DGEG")
                        .font(.headline)
                    LabeledContent("Gasóleo simples") { Text("1,689 €/L") }
                    LabeledContent("Gasolina simples 95") { Text("1,759 €/L") }
                }
            }
            .navigationTitle("Início")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Text("Olá, \(userName)")
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
