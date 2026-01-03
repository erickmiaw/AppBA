import Foundation

struct Activity: Identifiable, Codable {
    var id = UUID()
    var name: String
    var description: String
    var valueId: UUID // ID del valor relacionado
    var difficulty: Int // 1-3
    var isNew: Bool
}