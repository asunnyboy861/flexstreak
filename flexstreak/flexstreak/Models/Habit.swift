import Foundation
import SwiftUI

struct Habit: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var icon: String
    var colorHex: String
    var frequency: HabitFrequency
    var timesPerWeek: Int
    var reminderTime: Date?
    var reminderEnabled: Bool
    var createdAt: Date
    var isActive: Bool
    var notes: String?
    
    init(
        id: UUID = UUID(),
        name: String,
        icon: String = "star.fill",
        colorHex: String = "6366F1",
        frequency: HabitFrequency = .daily,
        timesPerWeek: Int = 3,
        reminderTime: Date? = nil,
        reminderEnabled: Bool = false,
        createdAt: Date = Date(),
        isActive: Bool = true,
        notes: String? = nil
    ) {
        self.id = id
        self.name = name
        self.icon = icon
        self.colorHex = colorHex
        self.frequency = frequency
        self.timesPerWeek = timesPerWeek
        self.reminderTime = reminderTime
        self.reminderEnabled = reminderEnabled
        self.createdAt = createdAt
        self.isActive = isActive
        self.notes = notes
    }
    
    var color: Color {
        Color(hex: colorHex)
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    static func == (lhs: Habit, rhs: Habit) -> Bool {
        lhs.id == rhs.id
    }
}
