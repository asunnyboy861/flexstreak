import SwiftUI

struct HabitDetailView: View {
    let habit: Habit
    
    @StateObject private var dataService = DataService.shared
    @Environment(\.dismiss) private var dismiss
    @State private var showingEditHabit = false
    @State private var showingDeleteConfirmation = false
    
    private var completions: [HabitCompletion] {
        dataService.completions(for: habit)
    }
    
    private var streakWeeks: Int {
        FlexibleStreakCalculator.shared.calculateFlexibleStreak(
            habit: habit,
            completions: completions
        )
    }
    
    private var bestStreak: Int {
        FlexibleStreakCalculator.shared.bestStreak(
            habit: habit,
            completions: completions
        )
    }
    
    private var weeklyProgress: WeeklyProgress {
        FlexibleStreakCalculator.shared.weeklyProgress(
            for: habit,
            completions: completions
        )
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                headerSection
                
                streakSection
                
                weeklyProgressSection
                
                reminderSection
                
                historySection
            }
            .padding()
        }
        .background(Color.brandBackground)
        .navigationTitle(habit.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Menu {
                    Button(action: { showingEditHabit = true }) {
                        Label("Edit", systemImage: "pencil")
                    }
                    
                    Button(role: .destructive, action: { showingDeleteConfirmation = true }) {
                        Label("Delete", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                        .font(.title3)
                        .foregroundColor(.brandPrimary)
                }
            }
        }
        .sheet(isPresented: $showingEditHabit) {
            HabitFormView(habit: habit) { updatedHabit in
                dataService.updateHabit(updatedHabit)
            }
        }
        .alert("Delete Habit", isPresented: $showingDeleteConfirmation) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                dataService.deleteHabit(habit)
                dismiss()
            }
        } message: {
            Text("Are you sure you want to delete '\(habit.name)'? This action cannot be undone.")
        }
    }
    
    private var headerSection: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(habit.color.opacity(0.15))
                    .frame(width: 64, height: 64)
                
                Image(systemName: habit.icon)
                    .font(.title)
                    .foregroundColor(habit.color)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(habit.name)
                    .font(.titleLarge)
                    .foregroundColor(.brandText)
                
                Text(habit.frequency.displayName)
                    .font(.bodyMedium)
                    .foregroundColor(.brandTextSecondary)
            }
            
            Spacer()
        }
    }
    
    private var streakSection: some View {
        HStack(spacing: 16) {
            VStack(spacing: 8) {
                Text("\(streakWeeks)")
                    .font(.displayMedium)
                    .foregroundColor(.brandPrimary)
                
                Text("Current Streak")
                    .font(.caption)
                    .foregroundColor(.brandTextSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(Color.brandCard)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
            
            VStack(spacing: 8) {
                Text("\(bestStreak)")
                    .font(.displayMedium)
                    .foregroundColor(.brandWarning)
                
                Text("Best Streak")
                    .font(.caption)
                    .foregroundColor(.brandTextSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(Color.brandCard)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
    }
    
    private var weeklyProgressSection: some View {
        WeeklyCalendarView(progress: weeklyProgress, color: habit.color)
    }
    
    private var reminderSection: some View {
        HStack {
            Image(systemName: habit.reminderEnabled ? "bell.fill" : "bell.slash")
                .font(.title3)
                .foregroundColor(habit.reminderEnabled ? .brandPrimary : .brandTextSecondary)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(habit.reminderEnabled ? "Reminder On" : "No Reminder")
                    .font(.bodyLarge)
                    .foregroundColor(.brandText)
                
                if habit.reminderEnabled, let time = habit.reminderTime {
                    Text(time.formattedTime)
                        .font(.caption)
                        .foregroundColor(.brandTextSecondary)
                }
            }
            
            Spacer()
        }
        .padding(16)
        .background(Color.brandCard)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
    
    private var historySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("History")
                .font(.titleMedium)
                .foregroundColor(.brandText)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 7), spacing: 4) {
                ForEach(0..<28, id: \.self) { offset in
                    let date = Date().adding(days: -offset)
                    let isCompleted = completions.contains { $0.completedAt.isSameDay(as: date) }
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(isCompleted ? habit.color : Color.gray.opacity(0.1))
                        .frame(height: 32)
                }
            }
        }
        .padding(16)
        .background(Color.brandCard)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    NavigationStack {
        HabitDetailView(habit: Habit(name: "Morning Walk", icon: "figure.walk", colorHex: "6366F1"))
    }
}
