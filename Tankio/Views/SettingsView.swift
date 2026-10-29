import SwiftUI

struct SettingsView: View {
    @AppStorage("stationsPerPage") private var stationsPerPage = 20
    @AppStorage("distanceUnit") private var distanceUnit = "km"
    @AppStorage("volumeUnit") private var volumeUnit = "L"
    @AppStorage("consumptionUnit") private var consumptionUnit = "L/100km"
    
    var body: some View {
        NavigationStack {
            Form {
                Stepper("Postos por página: \(stationsPerPage)",
                        value: $stationsPerPage, in: 10...50, step: 10)
                Section("Unidades") {
                    Picker("Distância", selection: $distanceUnit) {
                        Text("Quilómetros (km)").tag("km")
                        Text("Milhas (mi)").tag("mi")
                    }
                    Picker("Volume", selection: $volumeUnit) {
                        Text("Litros (L)").tag("L")
                        Text("Galões").tag("gal")
                    }
                    Picker("Consumo", selection: $consumptionUnit) {
                        Text("L/100 km").tag("L/100km")
                    }
                }
                
                .navigationTitle("Definições")
            }
        }
    }
}
