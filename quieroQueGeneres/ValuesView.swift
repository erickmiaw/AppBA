import SwiftUI

struct ValuesView: View {
    @State private var values: [Value] = []
    @State private var showingAddValue = false

    var body: some View {
        NavigationView {
            List {
                ForEach(values) { value in
                    Text("\(value.name) (\(value.area))")
                }
                .onDelete(perform: deleteValue)
            }
            .navigationTitle("Mis Valores")
            .toolbar {
                Button {
                    showingAddValue = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingAddValue) {
                AddValueView(values: $values)
            }
        }
    }

    func deleteValue(at offsets: IndexSet) {
        values.remove(atOffsets: offsets)
    }
}