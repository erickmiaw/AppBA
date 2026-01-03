import SwiftUI

struct PlanView: View {
    @State private var plans: [Plan] = []
    @State private var selectedDate = Date()

    var body: some View {
        VStack {
            DatePicker(
                "Selecciona una fecha",
                selection: $selectedDate,
                displayedComponents: [.date]
            )
            .datePickerStyle(.graphical)
            .padding()

            List {
                ForEach(plans) { plan in
                    Text("Actividad planificada") // TODO: Show activity name
                }
            }
        }
        .navigationTitle("Plan de Actividades")
    }
}