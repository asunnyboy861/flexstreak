import Foundation

enum HabitFrequency: String, Codable, CaseIterable, Identifiable {
    case daily = "daily"
    case weekdays = "weekdays"
    case weekends = "weekends"
    case timesPerWeek = "timesPerWeek"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .daily: return "Daily"
        case .weekdays: return "Weekdays"
        case .weekends: return "Weekends"
        case .timesPerWeek: return "Times per Week"
        }
    }
    
    var icon: String {
        switch self {
        case .daily: return "calendar.badge.clock"
        case .weekdays: return "building.2"
        case .weekends: return "sun.max"
        case .timesPerWeek: return "calendar"
        }
    }
    
    func expectedDays(in weekRange: Range<Date>, calendar: Calendar, timesPerWeek: Int = 3) -> [Date] {
        var days: [Date] = []
        var currentDay = calendar.startOfDay(for: weekRange.lowerBound)
        
        while currentDay < weekRange.upperBound {
            let weekday = calendar.component(.weekday, from: currentDay)
            
            let shouldInclude: Bool
            switch self {
            case .daily:
                shouldInclude = true
            case .weekdays:
                shouldInclude = (2...6).contains(weekday)
            case .weekends:
                shouldInclude = weekday == 1 || weekday == 7
            case .timesPerWeek:
                shouldInclude = true
            }
            
            if shouldInclude {
                days.append(currentDay)
            }
            
            guard let nextDay = calendar.date(byAdding: .day, value: 1, to: currentDay) else { break }
            currentDay = nextDay
        }
        
        return days
    }
}
