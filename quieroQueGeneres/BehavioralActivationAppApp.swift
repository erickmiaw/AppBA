import SwiftUI

@main
struct BehavioralActivationAppApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                WelcomeView()
                    .tabItem {
                        Label("Inicio", systemImage: "house")
                    }
                ValuesView()
                    .tabItem {
                        Label("Valores", systemImage: "heart")
                    }
                ActivitiesView()
                    .tabItem {
                        Label("Actividades", systemImage: "list.bullet")
                    }
                PlanView()
                    .tabItem {
                        Label("Plan", systemImage: "calendar")
                    }
                DailyRecordView()
                    .tabItem {
                        Label("Registro", systemImage: "note.text")
                    }
                ProgressView()
                    .tabItem {
                        Label("Progreso", systemImage: "chart.bar")
                    }
            }
        }
    }
}