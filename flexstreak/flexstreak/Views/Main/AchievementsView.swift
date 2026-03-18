import SwiftUI

struct AchievementsView: View {
    @StateObject private var achievementService = AchievementService.shared
    @StateObject private var dataService = DataService.shared
    
    private var unlockedAchievements: [Achievement] {
        achievementService.achievements.filter { $0.isUnlocked }
            .sorted { ($0.unlockedAt ?? Date()) > ($1.unlockedAt ?? Date()) }
    }
    
    private var lockedAchievements: [Achievement] {
        achievementService.achievements.filter { !$0.isUnlocked }
            .sorted { $0.points > $1.points }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    headerSection
                    
                    if !unlockedAchievements.isEmpty {
                        unlockedSection
                    }
                    
                    lockedSection
                }
                .padding()
            }
            .background(Color.brandBackground)
            .navigationTitle("Achievements")
            .onAppear {
                checkAchievements()
            }
        }
    }
    
    private var headerSection: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.brandPrimary.opacity(0.1))
                    .frame(width: 100, height: 100)
                
                Image(systemName: "trophy.fill")
                    .font(.system(size: 48))
                    .foregroundColor(.brandWarning)
            }
            
            VStack(spacing: 4) {
                Text("\(achievementService.unlockedCount) / \(achievementService.achievements.count)")
                    .font(.displayMedium)
                    .foregroundColor(.brandText)
                
                Text("Achievements Unlocked")
                    .font(.bodyMedium)
                    .foregroundColor(.brandTextSecondary)
            }
            
            HStack(spacing: 32) {
                VStack(spacing: 4) {
                    Text("\(achievementService.totalPoints)")
                        .font(.titleLarge)
                        .foregroundColor(.brandWarning)
                    
                    Text("Total Points")
                        .font(.caption)
                        .foregroundColor(.brandTextSecondary)
                }
                
                VStack(spacing: 4) {
                    Text("\(unlockedAchievements.count)")
                        .font(.titleLarge)
                        .foregroundColor(.brandPrimary)
                    
                    Text("Unlocked")
                        .font(.caption)
                        .foregroundColor(.brandTextSecondary)
                }
            }
            .padding(.top, 8)
        }
    }
    
    private var unlockedSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Unlocked")
                .font(.titleMedium)
                .foregroundColor(.brandText)
            
            ForEach(unlockedAchievements) { achievement in
                AchievementCard(achievement: achievement, isUnlocked: true)
            }
        }
    }
    
    private var lockedSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Locked")
                .font(.titleMedium)
                .foregroundColor(.brandText)
            
            if lockedAchievements.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 48))
                        .foregroundColor(.green)
                    
                    Text("All achievements unlocked!")
                        .font(.titleMedium)
                        .foregroundColor(.brandText)
                    
                    Text("You're a true habit master!")
                        .font(.bodyMedium)
                        .foregroundColor(.brandTextSecondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 40)
            } else {
                ForEach(lockedAchievements) { achievement in
                    AchievementCard(achievement: achievement, isUnlocked: false)
                }
            }
        }
    }
    
    private func checkAchievements() {
        let totalStreakWeeks = dataService.activeHabits().reduce(0) { total, habit in
            let completions = dataService.completions(for: habit)
            return total + FlexibleStreakCalculator.shared.calculateFlexibleStreak(
                habit: habit,
                completions: completions
            )
        }
        
        achievementService.checkAchievements(
            habits: dataService.habits,
            completions: dataService.completions,
            streakWeeks: totalStreakWeeks
        )
    }
}

struct AchievementCard: View {
    let achievement: Achievement
    let isUnlocked: Bool
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(isUnlocked ? achievement.color.opacity(0.15) : Color.gray.opacity(0.1))
                    .frame(width: 56, height: 56)
                
                Image(systemName: achievement.icon)
                    .font(.title2)
                    .foregroundColor(isUnlocked ? achievement.color : .gray)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(achievement.name)
                    .font(.bodyLarge)
                    .foregroundColor(isUnlocked ? .brandText : .gray)
                
                Text(achievement.description)
                    .font(.caption)
                    .foregroundColor(.brandTextSecondary)
                    .lineLimit(2)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("\(achievement.points)")
                    .font(.titleMedium)
                    .foregroundColor(isUnlocked ? .brandWarning : .gray)
                
                Text("pts")
                    .font(.caption2)
                    .foregroundColor(.brandTextSecondary)
            }
        }
        .padding(16)
        .background(Color.brandCard)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        .opacity(isUnlocked ? 1.0 : 0.6)
    }
}

struct AchievementUnlockView: View {
    let achievement: Achievement
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 24) {
            ZStack {
                Circle()
                    .fill(achievement.color.opacity(0.2))
                    .frame(width: 120, height: 120)
                
                Circle()
                    .fill(achievement.color.opacity(0.3))
                    .frame(width: 90, height: 90)
                
                Image(systemName: achievement.icon)
                    .font(.system(size: 48))
                    .foregroundColor(achievement.color)
            }
            
            VStack(spacing: 8) {
                Text("Achievement Unlocked!")
                    .font(.titleLarge)
                    .foregroundColor(.brandText)
                
                Text(achievement.name)
                    .font(.displayMedium)
                    .foregroundColor(achievement.color)
                
                Text(achievement.description)
                    .font(.bodyMedium)
                    .foregroundColor(.brandTextSecondary)
                    .multilineTextAlignment(.center)
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.brandWarning)
                    
                    Text("+\(achievement.points) points")
                        .font(.titleMedium)
                        .foregroundColor(.brandWarning)
                }
                .padding(.top, 8)
            }
            
            Button(action: { dismiss() }) {
                Text("Awesome!")
                    .font(.bodyLarge)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(achievement.color)
                    .cornerRadius(12)
            }
            .padding(.top, 16)
        }
        .padding(32)
        .background(Color.brandCard)
        .cornerRadius(24)
        .shadow(radius: 20)
    }
}

#Preview {
    AchievementsView()
}
