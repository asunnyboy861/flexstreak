import Foundation
import WidgetKit

final class DataService: ObservableObject {
    static let shared = DataService()
    
    private let habitsKey = "flexstreak_habits"
    private let completionsKey = "flexstreak_completions"
    
    private let appGroupIdentifier = "group.com.flexstreak.app"
    
    @Published var habits: [Habit] = []
    @Published var completions: [HabitCompletion] = []
    
    private var sharedDefaults: UserDefaults? {
        UserDefaults(suiteName: appGroupIdentifier)
    }
    
    private init() {
        loadData()
    }
    
    func loadData() {
        if let habitsData = UserDefaults.standard.data(forKey: habitsKey),
           let decodedHabits = try? JSONDecoder().decode([Habit].self, from: habitsData) {
            habits = decodedHabits
        }
        
        if let completionsData = UserDefaults.standard.data(forKey: completionsKey),
           let decodedCompletions = try? JSONDecoder().decode([HabitCompletion].self, from: completionsData) {
            completions = decodedCompletions
        }
    }
    
    func saveData() {
        if let habitsData = try? JSONEncoder().encode(habits) {
            UserDefaults.standard.set(habitsData, forKey: habitsKey)
        }
        
        if let completionsData = try? JSONEncoder().encode(completions) {
            UserDefaults.standard.set(completionsData, forKey: completionsKey)
        }
        
        updateWidgetData()
        checkAchievements()
    }
    
    private func updateWidgetData() {
        let progress = todayProgress()
        let completed = completedTodayCount()
        let total = todayHabits().count
        
        let topHabit = todayHabits()
            .filter { !isCompleted($0) }
            .first?.name ?? ""
        
        sharedDefaults?.set(progress, forKey: "widget_progress")
        sharedDefaults?.set(completed, forKey: "widget_completedCount")
        sharedDefaults?.set(total, forKey: "widget_totalCount")
        sharedDefaults?.set(topHabit, forKey: "widget_topHabit")
        
        WidgetCenter.shared.reloadTimelines(ofKind: "FlexStreakWidget")
    }
    
    private func checkAchievements() {
        let totalStreakWeeks = activeHabits().reduce(0) { total, habit in
            let habitCompletions = completions(for: habit)
            return total + FlexibleStreakCalculator.shared.calculateFlexibleStreak(
                habit: habit,
                completions: habitCompletions
            )
        }
        
        AchievementService.shared.checkAchievements(
            habits: habits,
            completions: completions,
            streakWeeks: totalStreakWeeks
        )
    }
    
    func addHabit(_ habit: Habit) {
        habits.append(habit)
        saveData()
    }
    
    func updateHabit(_ habit: Habit) {
        if let index = habits.firstIndex(where: { $0.id == habit.id }) {
            habits[index] = habit
            saveData()
        }
    }
    
    func deleteHabit(_ habit: Habit) {
        habits.removeAll { $0.id == habit.id }
        completions.removeAll { $0.habitId == habit.id }
        saveData()
        
        WidgetCenter.shared.reloadTimelines(ofKind: "FlexStreakWidget")
    }
    
    func toggleCompletion(for habit: Habit, on date: Date = Date()) {
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: date)
        
        if let existingIndex = completions.firstIndex(where: { completion in
            completion.habitId == habit.id &&
            calendar.isDate(completion.completedAt, inSameDayAs: startOfDay)
        }) {
            completions.remove(at: existingIndex)
        } else {
            let completion = HabitCompletion(habitId: habit.id, completedAt: startOfDay)
            completions.append(completion)
        }
        saveData()
    }
    
    func isCompleted(_ habit: Habit, on date: Date = Date()) -> Bool {
        let calendar = Calendar.current
        return completions.contains { completion in
            completion.habitId == habit.id &&
            calendar.isDate(completion.completedAt, inSameDayAs: date)
        }
    }
    
    func completions(for habit: Habit) -> [HabitCompletion] {
        completions.filter { $0.habitId == habit.id }
    }
    
    func completions(for habit: Habit, in dateRange: Range<Date>) -> [HabitCompletion] {
        completions.filter { completion in
            completion.habitId == habit.id &&
            dateRange.contains(completion.completedAt)
        }
    }
    
    func activeHabits() -> [Habit] {
        habits.filter { $0.isActive }
    }
    
    func todayHabits() -> [Habit] {
        let calendar = Calendar.current
        let today = Date()
        let weekday = calendar.component(.weekday, from: today)
        
        return activeHabits().filter { habit in
            switch habit.frequency {
            case .daily:
                return true
            case .weekdays:
                return (2...6).contains(weekday)
            case .weekends:
                return weekday == 1 || weekday == 7
            case .timesPerWeek:
                return true
            }
        }
    }
    
    func completedTodayCount() -> Int {
        todayHabits().filter { isCompleted($0) }.count
    }
    
    func todayProgress() -> Double {
        let today = todayHabits()
        guard !today.isEmpty else { return 0 }
        return Double(completedTodayCount()) / Double(today.count)
    }
    
    func longestStreak() -> Int {
        activeHabits().reduce(0) { currentMax, habit in
            let habitCompletions = completions(for: habit)
            let streak = FlexibleStreakCalculator.shared.calculateFlexibleStreak(
                habit: habit,
                completions: habitCompletions
            )
            return Swift.max(currentMax, streak)
        }
    }
    
    func totalCompletions() -> Int {
        completions.count
    }
}
