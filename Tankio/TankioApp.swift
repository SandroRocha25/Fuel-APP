import SwiftUI
import SwiftData

@main
struct TankioApp: App {
      var body: some Scene {
        WindowGroup {
            MainTabView()
        }
        .modelContainer(for: [Vehicle.self])
    }
}

