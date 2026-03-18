import Foundation
import SwiftUI

struct Achievement: Identifiable, Codable {
    let id: String
    let name: String
    let description: String
    let icon: String
    let colorHex: String
    let requirement: AchievementRequirement
    let points: Int
    
    var isUnlocked: Bool = false
    var unlockedAt: Date?
    
    var color: Color {
        Color(hex: colorHex)
    }
}

struct AchievementRequirement: Codable {
    let type: RequirementType
    let value: Int
    
    enum RequirementType: String, Codable {
        case totalCompletions = "total_completions"
        case streakWeeks = "streak_weeks"
        case perfectWeeks = "perfect_weeks"
        case habitsCreated = "habits_created"
        case earlyBird = "early_bird"
        case nightOwl = "night_owl"
        case consistent = "consistent"
        case diverse = "diverse"
    }
}

struct UserAchievements: Codable {
    var unlockedAchievements: [String: Date] = [:]
    var totalPoints: Int = 0
    
    mutating func unlock(_ achievementId: String, points: Int) -> Bool {
        guard unlockedAchievements[achievementId] == nil else { return false }
        unlockedAchievements[achievementId] = Date()
        totalPoints += points
        return true
    }
    
    func isUnlocked(_ achievementId: String) -> Bool {
        unlockedAchievements[achievementId] != nil
    }
}

final class AchievementService: ObservableObject {
    static let shared = AchievementService()
    
    @Published var achievements: [Achievement] = []
    @Published var userAchievements: UserAchievements = UserAchievements()
    @Published var recentlyUnlocked: Achievement?
    
    private let userAchievementsKey = "userAchievements"
    
    private init() {
        loadAchievements()
        loadUserAchievements()
    }
    
    private func loadAchievements() {
        achievements = [
            Achievement(
                id: "first_completion",
                name: "First Step",
                description: "Complete your first habit",
                icon: "figure.walk",
                colorHex: "22C55E",
                requirement: AchievementRequirement(type: .totalCompletions, value: 1),
                points: 10
            ),
            Achievement(
                id: "ten_completions",
                name: "Getting Started",
                description: "Complete 10 habits",
                icon: "star.fill",
                colorHex: "F59E0B",
                requirement: AchievementRequirement(type: .totalCompletions, value: 10),
                points: 25
            ),
            Achievement(
                id: "fifty_completions",
                name: "Building Momentum",
                description: "Complete 50 habits",
                icon: "flame.fill",
                colorHex: "F97316",
                requirement: AchievementRequirement(type: .totalCompletions, value: 50),
                points: 50
            ),
            Achievement(
                id: "hundred_completions",
                name: "Habit Hero",
                description: "Complete 100 habits",
                icon: "crown.fill",
                colorHex: "8B5CF6",
                requirement: AchievementRequirement(type: .totalCompletions, value: 100),
                points: 100
            ),
            Achievement(
                id: "five_hundred_completions",
                name: "Legend",
                description: "Complete 500 habits",
                icon: "trophy.fill",
                colorHex: "FFD700",
                requirement: AchievementRequirement(type: .totalCompletions, value: 500),
                points: 250
            ),
            Achievement(
                id: "one_week_streak",
                name: "Week One",
                description: "Maintain a 1-week streak",
                icon: "calendar.badge.checkmark",
                colorHex: "3B82F6",
                requirement: AchievementRequirement(type: .streakWeeks, value: 1),
                points: 30
            ),
            Achievement(
                id: "four_week_streak",
                name: "Monthly Master",
                description: "Maintain a 4-week streak",
                icon: "calendar.circle.fill",
                colorHex: "10B981",
                requirement: AchievementRequirement(type: .streakWeeks, value: 4),
                points: 100
            ),
            Achievement(
                id: "twelve_week_streak",
                name: "Quarterly Champion",
                description: "Maintain a 12-week streak",
                icon: "medal.fill",
                colorHex: "EC4899",
                requirement: AchievementRequirement(type: .streakWeeks, value: 12),
                points: 300
            ),
            Achievement(
                id: "perfect_week",
                name: "Perfect Week",
                description: "Complete all habits for a week",
                icon: "sparkles",
                colorHex: "FFD700",
                requirement: AchievementRequirement(type: .perfectWeeks, value: 1),
                points: 50
            ),
            Achievement(
                id: "five_perfect_weeks",
                name: "Consistency King",
                description: "Achieve 5 perfect weeks",
                icon: "crown.fill",
                colorHex: "FFD700",
                requirement: AchievementRequirement(type: .perfectWeeks, value: 5),
                points: 150
            ),
            Achievement(
                id: "first_habit",
                name: "Beginner",
                description: "Create your first habit",
                icon: "plus.circle.fill",
                colorHex: "14B8A6",
                requirement: AchievementRequirement(type: .habitsCreated, value: 1),
                points: 5
            ),
            Achievement(
                id: "five_habits",
                name: "Multi-Tasker",
                description: "Create 5 habits",
                icon: "list.bullet.rectangle.fill",
                colorHex: "6366F1",
                requirement: AchievementRequirement(type: .habitsCreated, value: 5),
                points: 25
            ),
            Achievement(
                id: "early_bird",
                name: "Early Bird",
                description: "Complete a habit before 7 AM",
                icon: "sunrise.fill",
                colorHex: "F59E0B",
                requirement: AchievementRequirement(type: .earlyBird, value: 1),
                points: 20
            ),
            Achievement(
                id: "night_owl",
                name: "Night Owl",
                description: "Complete a habit after 10 PM",
                icon: "moon.fill",
                colorHex: "6366F1",
                requirement: AchievementRequirement(type: .nightOwl, value: 1),
                points: 20
            ),
            Achievement(
                id: "diverse_habits",
                name: "Renaissance Person",
                description: "Create habits in 5 different categories",
                icon: "paintpalette.fill",
                colorHex: "EC4899",
                requirement: AchievementRequirement(type: .diverse, value: 5),
                points: 75
            )
        ]
        
        for index in achievements.indices {
            if let unlockedAt = userAchievements.unlockedAchievements[achievements[index].id] {
                achievements[index].isUnlocked = true
                achievements[index].unlockedAt = unlockedAt
            }
        }
    }
    
    private func loadUserAchievements() {
        guard let data = UserDefaults.standard.data(forKey: userAchievementsKey),
              let decoded = try? JSONDecoder().decode(UserAchievements.self, from: data) else {
            return
        }
        userAchievements = decoded
    }
    
    private func saveUserAchievements() {
        guard let data = try? JSONEncoder().encode(userAchievements) else { return }
        UserDefaults.standard.set(data, forKey: userAchievementsKey)
    }
    
    func checkAchievements(
        habits: [Habit],
        completions: [HabitCompletion],
        streakWeeks: Int
    ) {
        let totalCompletions = completions.count
        let habitsCreated = habits.count
        let perfectWeeks = calculatePerfectWeeks(habits: habits, completions: completions)
        let hasEarlyBird = hasEarlyBirdCompletion(completions: completions)
        let hasNightOwl = hasNightOwlCompletion(completions: completions)
        let categoryCount = countCategories(habits: habits)
        
        for index in achievements.indices {
            let achievement = achievements[index]
            guard !achievement.isUnlocked else { continue }
            
            var shouldUnlock = false
            
            switch achievement.requirement.type {
            case .totalCompletions:
                shouldUnlock = totalCompletions >= achievement.requirement.value
            case .streakWeeks:
                shouldUnlock = streakWeeks >= achievement.requirement.value
            case .perfectWeeks:
                shouldUnlock = perfectWeeks >= achievement.requirement.value
            case .habitsCreated:
                shouldUnlock = habitsCreated >= achievement.requirement.value
            case .earlyBird:
                shouldUnlock = hasEarlyBird
            case .nightOwl:
                shouldUnlock = hasNightOwl
            case .diverse:
                shouldUnlock = categoryCount >= achievement.requirement.value
            case .consistent:
                shouldUnlock = false
            }
            
            if shouldUnlock {
                unlockAchievement(at: index)
            }
        }
    }
    
    private func unlockAchievement(at index: Int) {
        achievements[index].isUnlocked = true
        achievements[index].unlockedAt = Date()
        
        if userAchievements.unlock(achievements[index].id, points: achievements[index].points) {
            recentlyUnlocked = achievements[index]
            saveUserAchievements()
            
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
        }
    }
    
    private func calculatePerfectWeeks(habits: [Habit], completions: [HabitCompletion]) -> Int {
        var perfectWeeks = 0
        let calendar = Calendar.current
        
        for weekOffset in 0..<52 {
            guard let weekStart = calendar.date(byAdding: .weekOfYear, value: -weekOffset, to: Date()) else { continue }
            let weekRange = FlexibleStreakCalculator.shared.weekRange(for: weekStart)
            
            var allComplete = true
            for habit in habits where habit.isActive {
                let expectedDays = habit.frequency.expectedDays(
                    in: weekRange,
                    calendar: calendar,
                    timesPerWeek: habit.timesPerWeek
                )
                
                for day in expectedDays {
                    let isCompleted = completions.contains { completion in
                        calendar.isDate(completion.completedAt, inSameDayAs: day) &&
                        completion.habitId == habit.id
                    }
                    
                    if !isCompleted {
                        allComplete = false
                        break
                    }
                }
                
                if !allComplete { break }
            }
            
            if allComplete && !habits.isEmpty {
                perfectWeeks += 1
            }
        }
        
        return perfectWeeks
    }
    
    private func hasEarlyBirdCompletion(completions: [HabitCompletion]) -> Bool {
        let calendar = Calendar.current
        return completions.contains { completion in
            let hour = calendar.component(.hour, from: completion.completedAt)
            return hour < 7
        }
    }
    
    private func hasNightOwlCompletion(completions: [HabitCompletion]) -> Bool {
        let calendar = Calendar.current
        return completions.contains { completion in
            let hour = calendar.component(.hour, from: completion.completedAt)
            return hour >= 22
        }
    }
    
    private func countCategories(habits: [Habit]) -> Int {
        let categories = Set(habits.compactMap { habit -> String? in
            let templates = HabitTemplates.all.filter { $0.name == habit.name }
            return templates.first?.category
        })
        return categories.count
    }
    
    var unlockedCount: Int {
        achievements.filter { $0.isUnlocked }.count
    }
    
    var totalPoints: Int {
        userAchievements.totalPoints
    }
    
    var nextAchievement: Achievement? {
        achievements.first { !$0.isUnlocked }
    }
}
