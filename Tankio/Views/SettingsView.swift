import SwiftUI

struct SettingsView: View {
    @AppStorage("distanceUnit") private var distanceUnit = "km"
    @AppStorage("volumeUnit") private var volumeUnit = "L"
    @AppStorage("consumptionUnit") private var consumptionUnit = "L/100km"
    var body: some View {
        NavigationStack {
            Form {
                Section("Unidades") {
                    Picker("Distancia", selection :$distanceUnit){
                        Text("Quilómetros (km)").tag("km")
                        Text("Milhas (mi").tag("mi")
                    }
                    Picker("Volume",selection : $volumeUnit){
                        Text("Litros").tag("L")
                        Text("Galoes").tag("gal")
                    }
                    Picker("Consumo", selection : $consumptionUnit) {
                        Text("L/100 km").tag("L/100km")
                    }
                }
            }
            .navigationTitle("Definições")
        }
    }
}

