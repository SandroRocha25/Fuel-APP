import SwiftUI

struct OnboardingView: View {
    @AppStorage("userName") private var userName = ""
    @AppStorage("userLocation") private var userLocation = ""
    @AppStorage("preferredFuel") private var preferredFuel = "Selecionar"
    @AppStorage("onboarding") private var onboarding = false

    var body: some View {
        NavigationStack {
            Form {
                TextField("Nome", text: $userName)
                TextField("Localidade", text: $userLocation)
                Picker("Combustível", selection: $preferredFuel) {
                    Text("Selecionar").tag("Selecionar")
                    Text("Gasóleo simples").tag("Gasóleo simples")
                    Text("Gasóleo especial").tag("Gasóleo especial")
                    Text("Gasolina simples 95").tag("Gasolina simples 95")
                    Text("Gasolina especial 95").tag("Gasolina especial 95")
                    Text("Gasolina 98").tag("Gasolina 98")
                    Text("Gasolina especial 98").tag("Gasolina especial 98")
                    Text("GPL Auto").tag("GPL Auto")
                }
                Button("Continuar") {
                    onboarding = true
                }
                .disabled(preferredFuel == "Selecionar")
            }
            .navigationTitle("Bem-vindo")
        }
    }
}

