import SwiftUI
import SwiftData

struct AddVehicleView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @State private var name = ""
    @State private var brand = ""
    @State private var model = ""
    @State private var selectedFuel: FuelType = .gasoleoSimples
    @State private var tankCapacity: Double = 50.0
    @State private var averageConsumption: Double = 5.5
    @State private var isPrimary = false
    
    private var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !brand.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Identificação do Veículo") {
                    TextField("Nome / Apelido (ex: O Meu Carro)", text: $name)
                    TextField("Marca (ex: Renault, Peugeot)", text: $brand)
                    TextField("Modelo (ex: Clio, 208)", text: $model)
                }
                
                Section("Combustível e Eficiência") {
                    Picker("Tipo de Combustível", selection: $selectedFuel) {
                        ForEach(FuelType.allCases) { fuel in
                            Text(fuel.rawValue).tag(fuel)
                        }
                    }
                    
                    HStack {
                        Text("Capacidade do Depósito")
                        Spacer()
                        Text("\(Int(tankCapacity)) L")
                            .foregroundStyle(.secondary)
                    }
                    Slider(value: $tankCapacity, in: 20...120, step: 1)
                    
                    HStack {
                        Text("Consumo Médio")
                        Spacer()
                        Text(String(format: "%.1f L/100km", averageConsumption))
                            .foregroundStyle(.secondary)
                    }
                    Slider(value: $averageConsumption, in: 3.0...15.0, step: 0.1)
                }
                
                Section {
                    Toggle("Definir como Veículo Principal", isOn: $isPrimary)
                }
            }
            .navigationTitle("Novo Veículo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") {
                        saveVehicle()
                    }
                    .disabled(!isFormValid)
                }
            }
        }
    }
    
    private func saveVehicle() {
        let vehicle = Vehicle(
            name: name,
            brand: brand,
            model: model,
            fuelType: selectedFuel,
            tankCapacity: tankCapacity,
            averageConsumption: averageConsumption,
            isPrimary: isPrimary
        )
        
        modelContext.insert(vehicle)
    
        dismiss()
    }
}

#Preview {
    AddVehicleView()
}
