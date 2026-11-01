import Foundation
import SwiftData

@Model
class Favorite {
    var addedAt: Date
    var station: Station?

    init(addedAt: Date) {
        self.addedAt = addedAt
    }
}
