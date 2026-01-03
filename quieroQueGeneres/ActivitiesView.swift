import SwiftUI

struct ActivitiesView: View {
    @State private var activities: [Activity] = []
    @State private var showingAddActivity = false

    var body: some View {
        NavigationView {
            List {
                ForEach(activities) { activity in
                    Text(activity.name)
                }
                .onDelete(perform: deleteActivity)
            }
            .navigationTitle("Mis Actividades")
            .toolbar {
                Button {
                    showingAddActivity = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingAddActivity) {
                AddActivityView(activities: $activities)
            }
        }
    }

    func deleteActivity(at offsets: IndexSet) {
        activities.remove(atOffsets: offsets)
    }
}