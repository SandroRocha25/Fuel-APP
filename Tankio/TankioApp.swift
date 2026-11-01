import SwiftUI
import SwiftData
import UserNotifications

@main
struct TankioApp: App {
    @AppStorage("onboarding") private var onboarding = false

    private func requestNotificationPermission() {
        UNUserNotificationCenter.current()
            .requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
                if let error = error {
                    print("Erro: \(error.localizedDescription)")
                    return
                }

                print(granted ? "Notificações autorizadas" : "Notificações recusadas")
            }
    }
    
    var body: some Scene {
        WindowGroup {
            Group {
                if onboarding {
                    MainTabView()
                } else {
                    OnboardingView()
                }
            }
            .task {
                requestNotificationPermission()
            }
        }
        .modelContainer(for: [Vehicle.self, Station.self, Price.self, Favorite.self])
    }
}
