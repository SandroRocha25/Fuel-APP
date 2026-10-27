import SwiftUI
import SwiftData

struct VehiclesView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Vehicle.createdAt, order: .reverse) private var vehicles: [Vehicle]
    
    @State private var showingAddSheet = false
    
    @State private var selectedVehicleToEdit: Vehicle?

    var body: some View {
        NavigationStack {
            Group {
                if vehicles.isEmpty {
                    ContentUnavailableView(
                        "Sem Veículos Registados",
                        systemImage: "car.fill",
                        description: Text("Regista o teu automóvel para estimar custos de abastecimento personalizados.")
                    )
                } else {
                    List {
                        ForEach(vehicles) { vehicle in
                            Button {
                                selectedVehicleToEdit = vehicle
                            } label: {
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        Text(vehicle.name)
                                            .font(.headline)
                                            .foregroundStyle(.primary)
                                        if vehicle.isPrimary {
                                            Text("Principal")
                                                .font(.caption2.bold())
                                                .padding(.horizontal, 6)
                                                .padding(.vertical, 2)
                                                .background(.blue.opacity(0.15))
                                                .foregroundStyle(.blue)
                                                .clipShape(Capsule())
                                        }
                                        Spacer()
                                        Text(vehicle.fuelType.rawValue)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                        
                                        // Indicador visual de chevron
                                        Image(systemName: "chevron.right")
                                            .font(.caption)
                                            .foregroundStyle(.tertiary)
                                    }
                                    
                                    HStack(spacing: 16) {
                                        Label("\(Int(vehicle.tankCapacity)) L", systemImage: "fuelpump")
                                        Label(String(format: "%.1f L/100km", vehicle.averageConsumption), systemImage: "gauge.with.dots.needle.bottom.50percent")
                                    }
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                                }
                                .padding(.vertical, 4)
                            }
                        }
                        .onDelete(perform: deleteVehicles)
                    }
                }
            }
            .navigationTitle("Veículos")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            
            .sheet(isPresented: $showingAddSheet) {
                AddVehicleView()
            }
            
            .sheet(item: $selectedVehicleToEdit) { vehicle in
                EditVehicleView(vehicle: vehicle)
            }
        }
    }

    private func deleteVehicles(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(vehicles[index])
        }
        try? modelContext.save()
    }
}
