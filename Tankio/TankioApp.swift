import SwiftUI
import SwiftData

@main
struct TankioApp: App {
    @AppStorage("onboarding") private var onboarding = false

    var body: some Scene {
        WindowGroup {
            if onboarding {
                MainTabView()
            } else {
                OnboardingView()
            }
        }
        .modelContainer(for: [Vehicle.self])
    }
}
