import Foundation

final class FlexibleStreakCalculator {
    static let shared = FlexibleStreakCalculator()
    static let defaultThreshold: Double = 0.70
    
    private init() {}
    
    func calculateFlexibleStreak(
        habit: Habit,
        completions: [HabitCompletion],
        threshold: Double = defaultThreshold
    ) -> Int {
        let calendar = Calendar.current
        var streakWeeks = 0
        var currentDate = calendar.startOfDay(for: Date())
        
        while streakWeeks < 520 {
            let weekRange = weekRange(for: currentDate, calendar: calendar)
            let expectedDays = habit.frequency.expectedDays(
                in: weekRange,
                calendar: calendar,
                timesPerWeek: habit.timesPerWeek
            )
            
            let completedDays = expectedDays.filter { day in
                completions.contains { calendar.isDate($0.completedAt, inSameDayAs: day) }
            }
            
            let completionRate: Double
            if habit.frequency == .timesPerWeek {
                let weeklyCompletions = completions.filter { weekRange.contains($0.completedAt) }.count
                completionRate = Double(weeklyCompletions) / Double(habit.timesPerWeek)
            } else {
                completionRate = expectedDays.isEmpty ? 0 : Double(completedDays.count) / Double(expectedDays.count)
            }
            
            if completionRate >= threshold {
                streakWeeks += 1
                guard let previousWeek = calendar.date(byAdding: .weekOfYear, value: -1, to: currentDate) else {
                    break
                }
                currentDate = previousWeek
            } else {
                break
            }
        }
        
        return streakWeeks
    }
    
    func weeklyProgress(
        for habit: Habit,
        completions: [HabitCompletion],
        weekOf date: Date = Date()
    ) -> WeeklyProgress {
        let calendar = Calendar.current
        let weekRange = self.weekRange(for: date, calendar: calendar)
        let expectedDays = habit.frequency.expectedDays(
            in: weekRange,
            calendar: calendar,
            timesPerWeek: habit.timesPerWeek
        )
        
        var dayStatuses: [WeeklyProgress.DayStatus] = []
        for day in expectedDays {
            let isCompleted = completions.contains { calendar.isDate($0.completedAt, inSameDayAs: day) }
            dayStatuses.append(WeeklyProgress.DayStatus(date: day, isCompleted: isCompleted))
        }
        
        let completionRate: Double
        if habit.frequency == .timesPerWeek {
            let weeklyCompletions = completions.filter { weekRange.contains($0.completedAt) }.count
            completionRate = min(Double(weeklyCompletions) / Double(habit.timesPerWeek), 1.0)
        } else {
            completionRate = expectedDays.isEmpty ? 0 : Double(dayStatuses.filter { $0.isCompleted }.count) / Double(expectedDays.count)
        }
        
        return WeeklyProgress(
            weekStart: weekRange.lowerBound,
            days: dayStatuses,
            completionRate: completionRate,
            isFlexibleStreakActive: completionRate >= Self.defaultThreshold,
            completedDays: dayStatuses.filter { $0.isCompleted }.count,
            totalDays: expectedDays.count
        )
    }
    
    func weekRange(for date: Date, calendar: Calendar = .current) -> Range<Date> {
        let components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        guard let startOfWeek = calendar.date(from: components),
              let endOfWeek = calendar.date(byAdding: .day, value: 7, to: startOfWeek) else {
            // Fallback to the current date as start and 7 days later if calculation fails
            return date..<date.addingTimeInterval(7 * 24 * 60 * 60)
        }
        return startOfWeek..<endOfWeek
    }
    
    func bestStreak(habit: Habit, completions: [HabitCompletion]) -> Int {
        let calendar = Calendar.current
        guard !completions.isEmpty else { return 0 }
        
        let sortedCompletions = completions.sorted { $0.completedAt < $1.completedAt }
        guard let firstCompletion = sortedCompletions.first else { return 0 }
        
        var bestStreak = 0
        let today = calendar.startOfDay(for: Date())
        let startDate = calendar.startOfDay(for: firstCompletion.completedAt)
        
        var checkDate = today
        
        while checkDate >= startDate {
            let streak = calculateFlexibleStreakFrom(
                habit: habit,
                completions: completions,
                fromDate: checkDate,
                threshold: Self.defaultThreshold
            )
            bestStreak = max(bestStreak, streak)
            
            guard let previousWeek = calendar.date(byAdding: .weekOfYear, value: -1, to: checkDate) else {
                break
            }
            checkDate = previousWeek
        }
        
        return bestStreak
    }
    
    func calculateFlexibleStreakFrom(
        habit: Habit,
        completions: [HabitCompletion],
        fromDate: Date,
        threshold: Double
    ) -> Int {
        let calendar = Calendar.current
        var streakWeeks = 0
        var currentDate = calendar.startOfDay(for: fromDate)
        
        while streakWeeks < 520 {
            let weekRange = weekRange(for: currentDate, calendar: calendar)
            let expectedDays = habit.frequency.expectedDays(
                in: weekRange,
                calendar: calendar,
                timesPerWeek: habit.timesPerWeek
            )
            
            let completedDays = expectedDays.filter { day in
                completions.contains { calendar.isDate($0.completedAt, inSameDayAs: day) }
            }
            
            let completionRate: Double
            if habit.frequency == .timesPerWeek {
                let weeklyCompletions = completions.filter { weekRange.contains($0.completedAt) }.count
                completionRate = Double(weeklyCompletions) / Double(habit.timesPerWeek)
            } else {
                completionRate = expectedDays.isEmpty ? 0 : Double(completedDays.count) / Double(expectedDays.count)
            }
            
            if completionRate >= threshold {
                streakWeeks += 1
                guard let previousWeek = calendar.date(byAdding: .weekOfYear, value: -1, to: currentDate) else {
                    break
                }
                currentDate = previousWeek
            } else {
                break
            }
        }
        
        return streakWeeks
    }
}
