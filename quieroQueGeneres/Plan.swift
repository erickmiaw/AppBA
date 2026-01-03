import Foundation

struct Plan: Identifiable, Codable {
    var id = UUID()
    var activityId: UUID
    var date: Date
    var isCompleted: Bool
}