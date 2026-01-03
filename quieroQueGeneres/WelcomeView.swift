import SwiftUI

struct WelcomeView: View {
    @State private var showingRegistration = false

    var body: some View {
        VStack {
            Text("Bienvenido a Activación Conductual")
                .font(.largeTitle)
                .padding()

            Text("Esta app te ayudará a mejorar tu estado de ánimo a través de actividades significativas.")
                .multilineTextAlignment(.center)
                .padding()

            Button("Empezar") {
                showingRegistration = true
            }
            .buttonStyle(.borderedProminent)
        }
        .sheet(isPresented: $showingRegistration) {
            RegistrationView()
        }
    }
}