import Foundation

struct WeeklyProgress: Identifiable {
    let id = UUID()
    let weekStart: Date
    let days: [DayStatus]
    let completionRate: Double
    let isFlexibleStreakActive: Bool
    let completedDays: Int
    let totalDays: Int
    
    struct DayStatus: Identifiable {
        let id = UUID()
        let date: Date
        let isCompleted: Bool
        let dayName: String
        
        init(date: Date, isCompleted: Bool, calendar: Calendar = .current) {
            self.date = date
            self.isCompleted = isCompleted
            
            let formatter = DateFormatter()
            formatter.dateFormat = "EEE"
            self.dayName = formatter.string(from: date)
        }
    }
    
    var percentageText: String {
        "\(Int(completionRate * 100))%"
    }
    
    var statusText: String {
        if isFlexibleStreakActive {
            return "Streak active! 🎉"
        } else if completionRate >= 0.5 {
            return "Keep going! 💪"
        } else {
            return "You've got this! 🌟"
        }
    }
}
