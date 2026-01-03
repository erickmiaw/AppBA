import Foundation

struct Value: Identifiable, Codable {
    var id = UUID()
    var name: String
    var area: String // Familia, amigos, salud, etc.
}