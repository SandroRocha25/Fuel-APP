import SwiftUI

enum AppTab: Hashable {
    case stations
    case map
    case favorites
    case vehicles
    case settings
}

struct MainTabView: View {
    @State private var selectedTab: AppTab = .stations

    var body: some View {
        TabView(selection: $selectedTab) {
            
            HomeView()
                .tabItem {
                    Label {
                        Text("Início")
                    } icon: {
                        Image(systemName: "house")
                            .environment(\.symbolVariants, .none)
                    }
                }
                .tag(AppTab.stations)
            
            StationsMapView()
                .tabItem {
                    Label {
                        Text("Mapa")
                    } icon: {
                        Image(systemName: "map")
                            .environment(\.symbolVariants, .none)
                    }
                }
                .tag(AppTab.map)
            
            FavoritesView()
                .tabItem {
                    Label {
                        Text("Favoritos")
                    } icon: {
                        Image(systemName: "star")
                            .environment(\.symbolVariants, .none)
                    }
                }
                .tag(AppTab.favorites)
            
            VehiclesView()
                .tabItem {
                    Label {
                        Text("Veículos")
                    } icon: {
                        Image(systemName: "car.2")
                            .environment(\.symbolVariants, .none)
                    }
                }
                .tag(AppTab.vehicles)

            SettingsView()
                .tabItem {
                    Label {
                        Text("Definições")
                    } icon: {
                        Image(systemName: "gearshape")
                            .environment(\.symbolVariants, .none)
                    }
                }
                .tag(AppTab.settings)
        }
        .tint(Color.tankioOrange)
    }
}

#Preview {
    MainTabView()
}
