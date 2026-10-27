import SwiftUI
import SwiftData

struct EditVehicleView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @Bindable var vehicle: Vehicle
    
    @State private var name: String
    @State private var brand: String
    @State private var model: String
    @State private var selectedFuel: FuelType
    @State private var tankCapacity: Double
    @State private var averageConsumption: Double
    @State private var isPrimary: Bool
    
    init(vehicle: Vehicle) {
        self.vehicle = vehicle
        _name = State(initialValue: vehicle.name)
        _brand = State(initialValue: vehicle.brand)
        _model = State(initialValue: vehicle.model)
        _selectedFuel = State(initialValue: vehicle.fuelType)
        _tankCapacity = State(initialValue: vehicle.tankCapacity)
        _averageConsumption = State(initialValue: vehicle.averageConsumption)
        _isPrimary = State(initialValue: vehicle.isPrimary)
    }

    private var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !brand.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Identificação do Veículo") {
                    TextField("Nome / Apelido", text: $name)
                    TextField("Marca", text: $brand)
                    TextField("Modelo", text: $model)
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
            .navigationTitle("Editar Veículo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Gravar") {
                        saveChanges()
                    }
                    .disabled(!isFormValid)
                }
            }
        }
    }
    
    private func saveChanges() {
        
        vehicle.name = name
        vehicle.brand = brand
        vehicle.model = model
        vehicle.fuelType = selectedFuel
        vehicle.tankCapacity = tankCapacity
        vehicle.averageConsumption = averageConsumption
        vehicle.isPrimary = isPrimary
        
        try? modelContext.save()
        dismiss()
    }
}
