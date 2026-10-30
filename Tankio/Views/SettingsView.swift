import SwiftUI
import UserNotifications

struct SettingsView: View {
    @AppStorage("stationsPerPage") private var stationsPerPage = 20
    @AppStorage("distanceUnit") private var distanceUnit = "km"
    @AppStorage("volumeUnit") private var volumeUnit = "L"
    @AppStorage("consumptionUnit") private var consumptionUnit = "L/100km"
    @AppStorage("preferredFuel") private var preferredFuel = "Gasoleo simples"
    @AppStorage("cacheDuration") private var cacheDuration = 30
    @AppStorage("alertHour") private var alertHour = 9
    @AppStorage("alertMinute") private var alertMinute = 0
    @State private var selectedTime = Date()
    
    var body: some View {
        NavigationStack {
            Form {
                Stepper("Postos por página: \(stationsPerPage)",
                        value: $stationsPerPage, in: 10...50, step: 10)
                Section("Unidades") {
                    Picker("Distância", selection: $distanceUnit) {
                        Text("Quilómetros (km)").tag("km")
                        Text("Milhas (mi)").tag("mi")
                    }
                    
                    Picker("Volume", selection: $volumeUnit) {
                        Text("Litros (L)").tag("L")
                        Text("Galões").tag("gal")
                    }
                    Picker("Consumo", selection: $consumptionUnit) {
                        Text("L/100 km").tag("L/100km")
                    }
                }
                Section("Combustivel") {
                    Picker("Combustivel Preferido", selection : $preferredFuel) {
                        Text("Gasóleo simples").tag("Gasóleo simples")
                        Text("Gasóleo especial").tag("Gasóleo especial")
                        Text("Gasolina simples 95").tag("Gasolina simples 95")
                        Text("Gasolina especial 95").tag("Gasolina especial 95")
                        Text("Gasolina 98").tag("Gasolina 98")
                        Text("Gasolina especial 98").tag("Gasolina especial 98")
                        Text("GPL Auto").tag("GPL Auto")
                    }
                }
                Section("Cache") {
                    Picker("Validade da Cache", selection : $cacheDuration) {
                        Text("15 minutos").tag(15)
                        Text("30 minutos").tag(15)
                        Text("60 minutos").tag(60)
                    }
                }
                DatePicker("Hora do alerta",
                           selection: $selectedTime,
                           displayedComponents: .hourAndMinute)
                .onAppear {
                    loadAlertTime()
                }
                .onChange(of: selectedTime) {
                    saveAlertTime()
                }
                .navigationTitle("Definições")
            }
        }
    }
        
        private func loadAlertTime() {
            var components = DateComponents()
            components.hour = alertHour
            components.minute = alertMinute

            if let date = Calendar.current.date(from: components) {
                selectedTime = date
            }
        }

        private func saveAlertTime() {
            let components = Calendar.current.dateComponents(
                [.hour, .minute],
                from: selectedTime
            )

            alertHour = components.hour ?? 9
            alertMinute = components.minute ?? 0
            
            scheduleDailyNotification()
        }
    
    private func scheduleDailyNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Tankio"
        content.body = "Está na hora de consultar os preços dos combustíveis!"
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = alertHour
        dateComponents.minute = alertMinute

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: dateComponents,
            repeats: true
        )

        let request = UNNotificationRequest(
            identifier: "dailyFuelAlert",
            content: content,
            trigger: trigger
        )

        let center = UNUserNotificationCenter.current()

        center.removePendingNotificationRequests(
            withIdentifiers: ["dailyFuelAlert"]
        )

        center.add(request) { error in
            if let error = error {
                print("Erro ao agendar notificação: \(error.localizedDescription)")
            } else {
                print("Notificação diária agendada")
            }
        }
    }

    }

