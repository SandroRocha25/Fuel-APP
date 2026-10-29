import SwiftUI

struct SettingsView: View {
    @AppStorage("stationsPerPage") private var stationsPerPage = 20

    var body: some View {
        NavigationStack {
            Form {
                Stepper("Postos por página: \(stationsPerPage)",
                        value: $stationsPerPage, in: 10...50, step: 10)
            }
            .navigationTitle("Definições")
        }
    }
}
