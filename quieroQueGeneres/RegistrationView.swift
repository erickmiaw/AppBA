import SwiftUI

struct RegistrationView: View {
    @Environment(\.dismiss) var dismiss
    @State private var name = ""

    var body: some View {
        VStack {
            Text("Registro")
                .font(.title)
                .padding()

            TextField("Tu nombre", text: $name)
                .padding()
                .border(.gray)
                .padding()

            Button("Continuar") {
                // Aquí guardarías el nombre (si es necesario) y cerrarías la vista
                dismiss()
            }
            .buttonStyle(.borderedProminent)
        }
    }
}