import Foundation

struct DailyRecord: Identifiable, Codable {
    var id = UUID()
    var date: Date
    var mood: Int // 1-10
    var note: String
    var completedActivities: [UUID] // IDs de las actividades completadas
}