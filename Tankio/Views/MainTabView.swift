import SwiftUI

enum AppTab: Hashable {
    case stations
    case map
    case favorites
    case settings
}

struct MainTabView: View {
    @State private var selectedTab: AppTab = .stations

    var body: some View {
        TabView(selection: $selectedTab) {
            StationsView()
                .tabItem {
                    Label("Postos", systemImage: "fuelpump")
                }
                .tag(AppTab.stations)
            
            StationsMapView()
                .tabItem {
                    Label("Mapa", systemImage: "map")
                }
                .tag(AppTab.map)
            
            FavoritesView()
                .tabItem {
                    Label("Favoritos", systemImage: "star")
                }
                .tag(AppTab.favorites)
            VehiclesView()
                .tabItem{
                    Label("Veículos",systemImage: "car.2")
                }

            SettingsView()
                .tabItem {
                    Label("Definições", systemImage: "gearshape")
                }
                .tag(AppTab.settings)
        }
    }
}

#Preview {
    MainTabView()
}
