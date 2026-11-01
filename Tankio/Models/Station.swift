import Foundation
import SwiftData

@Model
class Station {
    var id: Int
    var name: String
    var brand: String
    var municipality: String

    init(id: Int, name: String, brand: String, municipality: String) {
        self.id = id
        self.name = name
        self.brand = brand
        self.municipality = municipality
    }
}
