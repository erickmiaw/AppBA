import SwiftUI

struct DailyRecordView: View {
    @State private var mood: Int = 5
    @State private var note: String = ""
    @State private var completedActivities: [UUID] = [] // TODO: Populate from available activities

    var body: some View {
        Form {
            Section("Estado de ánimo") {
                Stepper("Estado de ánimo: \(mood)", value: $mood, in: 1...10)
            }

            Section("Nota") {
                TextEditor(text: $note)
                    .frame(height: 100)
            }

            Section("Actividades completadas") {
                // TODO: List of completed activities
            }
        }
        .navigationTitle("Registro Diario")
    }
}