import Foundation
import SwiftData

enum FuelType: String, CaseIterable, Codable, Identifiable {
    case gasoleoSimples = "Gasóleo Simples"
    case gasoleoEspecial = "Gasóleo Especial"
    case gasolina95 = "Gasolina 95 Simples"
    case gasolina98 = "Gasolina 98"
    case gpl = "GPL Auto"
    case eletrico = "Elétrico"
    
    var id: String { rawValue }
}

@Model
final class Vehicle {
    var id: UUID
    var name: String
    var brand: String
    var model: String
    var fuelType: FuelType
    var tankCapacity: Double
    var averageConsumption: Double
    var isPrimary: Bool
    var createdAt: Date
    init(
        name: String,
        brand: String,
        model: String,
        fuelType: FuelType = .gasoleoSimples,
        tankCapacity: Double = 50.0,
        averageConsumption: Double = 5.5,
        isPrimary: Bool = false
    ) {
        self.id = UUID()
        self.name = name
        self.brand = brand
        self.model = model
        self.fuelType = fuelType
        self.tankCapacity = tankCapacity
        self.averageConsumption = averageConsumption
        self.isPrimary = isPrimary
        self.createdAt = Date()
    }
}
