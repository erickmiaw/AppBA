import SwiftUI

struct AddActivityView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var activities: [Activity]
    @State private var name = ""
    @State private var description = ""
    @State private var valueId = UUID() // TODO: Populate from available values
    @State private var difficulty = 1
    @State private var isNew = true

    var body: some View {
        NavigationView {
            Form {
                TextField("Nombre de la actividad", text: $name)
                TextField("Descripción", text: $description)
                // TODO: Picker for valueId
                Stepper("Dificultad: \(difficulty)", value: $difficulty, in: 1...3)
                Toggle("¿Actividad nueva?", isOn: $isNew)
            }
            .navigationTitle("Nueva Actividad")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") {
                        let newActivity = Activity(name: name, description: description, valueId: valueId, difficulty: difficulty, isNew: isNew)
                        activities.append(newActivity)
                        dismiss()
                    }
                }
            }
        }
    }
}