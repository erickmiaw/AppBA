import SwiftUI

struct AddValueView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var values: [Value]
    @State private var name = ""
    @State private var area = ""

    var body: some View {
        NavigationView {
            Form {
                TextField("Nombre del valor", text: $name)
                TextField("Área (familia, amigos, etc.)", text: $area)
            }
            .navigationTitle("Nuevo Valor")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") {
                        let newValue = Value(name: name, area: area)
                        values.append(newValue)
                        dismiss()
                    }
                }
            }
        }
    }
}