import Foundation

struct HabitCompletion: Identifiable, Codable, Hashable {
    let id: UUID
    let habitId: UUID
    let completedAt: Date
    var notes: String?
    
    init(
        id: UUID = UUID(),
        habitId: UUID,
        completedAt: Date = Date(),
        notes: String? = nil
    ) {
        self.id = id
        self.habitId = habitId
        self.completedAt = completedAt
        self.notes = notes
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    static func == (lhs: HabitCompletion, rhs: HabitCompletion) -> Bool {
        lhs.id == rhs.id
    }
}
