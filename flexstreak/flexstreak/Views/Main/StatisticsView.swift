import SwiftUI
import Charts

struct StatisticsView: View {
    @StateObject private var dataService = DataService.shared
    
    private var activeHabits: [Habit] {
        dataService.activeHabits()
    }
    
    private var totalCompletions: Int {
        dataService.completions.count
    }
    
    private var totalStreakWeeks: Int {
        activeHabits.reduce(0) { total, habit in
            let completions = dataService.completions(for: habit)
            return total + FlexibleStreakCalculator.shared.calculateFlexibleStreak(
                habit: habit,
                completions: completions
            )
        }
    }
    
    private var weeklyData: [WeeklyData] {
        let calendar = Calendar.current
        var data: [WeeklyData] = []
        
        for weekOffset in 0..<4 {
            guard let weekStart = calendar.date(byAdding: .weekOfYear, value: -weekOffset, to: Date()) else { continue }
            let weekRange = FlexibleStreakCalculator.shared.weekRange(for: weekStart)
            
            var completedCount = 0
            var totalCount = 0
            
            for habit in activeHabits {
                let expectedDays = habit.frequency.expectedDays(in: weekRange, calendar: calendar, timesPerWeek: habit.timesPerWeek)
                let habitCompletions = dataService.completions(for: habit, in: weekRange)
                
                completedCount += expectedDays.filter { day in
                    habitCompletions.contains { calendar.isDate($0.completedAt, inSameDayAs: day) }
                }.count
                totalCount += expectedDays.count
            }
            
            let rate = totalCount > 0 ? Double(completedCount) / Double(totalCount) : 0
            
            data.append(WeeklyData(
                week: weekOffset,
                weekStart: weekStart,
                completionRate: rate,
                completed: completedCount,
                total: totalCount
            ))
        }
        
        return data.reversed()
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    overviewSection
                    
                    weeklyChartSection
                    
                    habitsBreakdownSection
                }
                .padding()
            }
            .background(Color.brandBackground)
            .navigationTitle("Progress")
        }
    }
    
    private var overviewSection: some View {
        HStack(spacing: 16) {
            StatCard(
                title: "Total Habits",
                value: activeHabits.count,
                icon: "list.bullet",
                color: .brandPrimary
            )
            
            StatCard(
                title: "Completions",
                value: totalCompletions,
                icon: "checkmark.circle",
                color: .brandAccent
            )
            
            StatCard(
                title: "Active Streaks",
                value: totalStreakWeeks,
                icon: "flame",
                color: .orange
            )
        }
    }
    
    private var weeklyChartSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Weekly Progress")
                .font(.titleMedium)
                .foregroundColor(.brandText)
            
            if #available(iOS 16.0, *) {
                Chart(weeklyData) { data in
                    BarMark(
                        x: .value("Week", "Week \(data.week + 1)"),
                        y: .value("Rate", data.completionRate * 100)
                    )
                    .foregroundStyle(Color.brandAccent.gradient)
                    .cornerRadius(8)
                }
                .chartYAxis {
                    AxisMarks(position: .leading, values: [0, 25, 50, 75, 100]) { value in
                        AxisGridLine()
                        AxisValueLabel {
                            if let intValue = value.as(Double.self) {
                                Text("\(Int(intValue))%")
                            }
                        }
                    }
                }
                .chartYScale(domain: 0...100)
                .frame(height: 200)
            } else {
                ForEach(weeklyData) { data in
                    HStack {
                        Text("Week \(data.week + 1)")
                            .font(.bodyMedium)
                            .foregroundColor(.brandTextSecondary)
                        
                        Spacer()
                        
                        Text("\(Int(data.completionRate * 100))%")
                            .font(.captionBold)
                            .foregroundColor(.brandAccent)
                    }
                    
                    ProgressView(value: data.completionRate)
                        .progressViewStyle(LinearProgressViewStyle(tint: .brandAccent))
                }
            }
        }
        .padding(16)
        .background(Color.brandCard)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
    
    private var habitsBreakdownSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Habits Breakdown")
                .font(.titleMedium)
                .foregroundColor(.brandText)
            
            if activeHabits.isEmpty {
                Text("No habits to show")
                    .font(.bodyMedium)
                    .foregroundColor(.brandTextSecondary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.vertical, 20)
            } else {
                ForEach(activeHabits) { habit in
                    HStack(spacing: 12) {
                        Circle()
                            .fill(habit.color)
                            .frame(width: 12, height: 12)
                        
                        Text(habit.name)
                            .font(.bodyLarge)
                            .foregroundColor(.brandText)
                        
                        Spacer()
                        
                        let completions = dataService.completions(for: habit)
                        let streak = FlexibleStreakCalculator.shared.calculateFlexibleStreak(
                            habit: habit,
                            completions: completions
                        )
                        
                        Text("\(streak) weeks")
                            .font(.captionBold)
                            .foregroundColor(.brandTextSecondary)
                    }
                }
            }
        }
        .padding(16)
        .background(Color.brandCard)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

struct StatCard: View {
    let title: String
    let value: Int
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            
            Text("\(value)")
                .font(.titleLarge)
                .fontWeight(.bold)
                .foregroundColor(.brandText)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.brandTextSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color.brandCard)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

struct WeeklyData: Identifiable {
    let id = UUID()
    let week: Int
    let weekStart: Date
    let completionRate: Double
    let completed: Int
    let total: Int
}

#Preview {
    StatisticsView()
}
