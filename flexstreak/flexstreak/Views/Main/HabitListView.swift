import SwiftUI

struct HabitListView: View {
    @StateObject private var dataService = DataService.shared
    @State private var showingAddHabit = false
    @State private var showingTemplates = false
    
    private var activeHabits: [Habit] {
        dataService.activeHabits()
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    if activeHabits.isEmpty {
                        EmptyStateView(
                            icon: "plus.circle",
                            title: "No Habits Yet",
                            subtitle: "Add your first habit to start building your streak",
                            actionTitle: "Add Habit",
                            action: { showingAddHabit = true }
                        )
                        .padding(.top, 60)
                    } else {
                        ForEach(activeHabits) { habit in
                            NavigationLink(destination: HabitDetailView(habit: habit)) {
                                HabitListRow(habit: habit, dataService: dataService)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                }
                .padding()
            }
            .background(Color.brandBackground)
            .navigationTitle("All Habits")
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
                        Image(systemName: "plus")
                            .font(.title3)
                            .foregroundColor(.brandPrimary)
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
}

struct HabitListRow: View {
    let habit: Habit
    let dataService: DataService
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(habit.color.opacity(0.15))
                    .frame(width: 48, height: 48)
                
                Image(systemName: habit.icon)
                    .font(.title3)
                    .foregroundColor(habit.color)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(habit.name)
                    .font(.titleMedium)
                    .foregroundColor(.brandText)
                
                Text(habit.frequency.displayName)
                    .font(.caption)
                    .foregroundColor(.brandTextSecondary)
            }
            
            Spacer()
            
            let completions = dataService.completions(for: habit)
            let streak = FlexibleStreakCalculator.shared.calculateFlexibleStreak(
                habit: habit,
                completions: completions
            )
            
            if streak > 0 {
                StreakBadge(weeks: streak, isBest: false)
            }
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.brandTextSecondary.opacity(0.5))
        }
        .padding(16)
        .background(Color.brandCard)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    HabitListView()
}
