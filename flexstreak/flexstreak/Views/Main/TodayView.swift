import SwiftUI

struct TodayView: View {
    @StateObject private var dataService = DataService.shared
    @State private var showCelebration = false
    @State private var showMilestoneCelebration = false
    @State private var completedHabitName = ""
    @State private var currentMilestone: MilestoneCelebration?
    @State private var showingAddHabit = false
    @State private var showingTemplates = false
    
    private var todayHabits: [Habit] {
        dataService.todayHabits()
    }
    
    private var completedCount: Int {
        dataService.completedTodayCount()
    }
    
    private var progress: Double {
        dataService.todayProgress()
    }
    
    private var motivationalQuote: String {
        let quotes = [
            "Small steps lead to big changes!",
            "Progress, not perfection.",
            "You're doing great!",
            "One day at a time.",
            "Every completion counts!",
            "Keep showing up!",
            "Your future self will thank you.",
            "Consistency beats intensity."
        ]
        return quotes.randomElement() ?? "Keep going!"
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    headerSection
                    
                    progressSection
                    
                    habitsSection
                }
                .padding()
            }
            .background(Color.brandBackground)
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Menu {
                        Button(action: { showingAddHabit = true }) {
                            Label("Custom Habit", systemImage: "plus.circle")
                        }
                        
                        Button(action: { showingTemplates = true }) {
                            Label("From Template", systemImage: "square.grid.2x2")
                        }
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.brandPrimary)
                    }
                }
            }
            .overlay {
                if showCelebration {
                    CelebrationView(habitName: completedHabitName) {
                        showCelebration = false
                    }
                }
                
                if showMilestoneCelebration, let milestone = currentMilestone {
                    MilestoneCelebrationView(celebration: milestone) {
                        showMilestoneCelebration = false
                        currentMilestone = nil
                    }
                }
            }
            .sheet(isPresented: $showingAddHabit) {
                HabitFormView(habit: nil) { habit in
                    dataService.addHabit(habit)
                }
            }
            .sheet(isPresented: $showingTemplates) {
                HabitTemplateView { template in
                    let habit = template.toHabit()
                    dataService.addHabit(habit)
                }
            }
        }
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(Date().greeting)
                .font(.titleMedium)
                .foregroundColor(.brandTextSecondary)
            
            Text("Your Habits")
                .font(.displayLarge)
                .foregroundColor(.brandText)
            
            Text(motivationalQuote)
                .font(.bodyMedium)
                .foregroundColor(.brandTextSecondary)
                .padding(.top, 4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var progressSection: some View {
        VStack(spacing: 20) {
            ProgressRing(progress: progress, color: .brandAccent)
            
            HStack(spacing: 32) {
                StatItem(value: completedCount, label: "Done", color: .brandAccent)
                StatItem(value: todayHabits.count - completedCount, label: "Remaining", color: .brandWarning)
            }
        }
        .padding(.vertical, 8)
    }
    
    private var habitsSection: some View {
        VStack(spacing: 16) {
            if todayHabits.isEmpty {
                EmptyStateView(
                    icon: "plus.circle",
                    title: "No Habits for Today",
                    subtitle: "Add some habits to start building your streak",
                    actionTitle: "Add Habit",
                    action: { showingAddHabit = true }
                )
                .padding(.top, 40)
            } else {
                ForEach(todayHabits) { habit in
                    let isCompleted = dataService.isCompleted(habit)
                    let completions = dataService.completions(for: habit)
                    let streak = FlexibleStreakCalculator.shared.calculateFlexibleStreak(
                        habit: habit,
                        completions: completions
                    )
                    
                    HabitCard(
                        habit: habit,
                        isCompleted: isCompleted,
                        streakWeeks: streak,
                        onTap: {
                            let previousStreak = streak
                            dataService.toggleCompletion(for: habit)
                            if !isCompleted {
                                completedHabitName = habit.name
                                showCelebration = true
                                
                                let newCompletions = dataService.completions(for: habit)
                                let newStreak = FlexibleStreakCalculator.shared.calculateFlexibleStreak(
                                    habit: habit,
                                    completions: newCompletions
                                )
                                
                                if let milestone = CelebrationService.shared.checkAndTriggerCelebration(
                                    habit: habit,
                                    previousStreak: previousStreak,
                                    newStreak: newStreak
                                ) {
                                    currentMilestone = milestone
                                    showMilestoneCelebration = true
                                }
                            }
                        }
                    )
                }
            }
        }
    }
}

#Preview {
    TodayView()
}
