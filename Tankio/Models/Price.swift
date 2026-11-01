import Foundation
import SwiftData

@Model
class Price {
    var fuel: String
    var value: Double
    var date: Date
    var station: Station?

    init(fuel: String, value: Double, date: Date) {
        self.fuel = fuel
        self.value = value
        self.date = date
    }
}
