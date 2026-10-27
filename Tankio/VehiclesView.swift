import SwiftUI

struct CarView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Veículos",
                systemImage: "car.2",
                description: Text("Criação dos meus veiculos")
            )
            .navigationTitle("Veículos")
        }
    }
}

#Preview {
    CarView()
}
