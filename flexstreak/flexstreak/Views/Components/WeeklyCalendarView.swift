import SwiftUI

struct WeeklyCalendarView: View {
    let progress: WeeklyProgress
    let color: Color
    
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Text("This Week")
                    .font(.titleMedium)
                    .foregroundColor(.brandText)
                
                Spacer()
                
                Text(progress.statusText)
                    .font(.caption)
                    .foregroundColor(progress.isFlexibleStreakActive ? .brandAccent : .brandTextSecondary)
            }
            
            HStack(spacing: 8) {
                ForEach(progress.days) { day in
                    VStack(spacing: 6) {
                        Text(day.dayName)
                            .font(.captionBold)
                            .foregroundColor(.brandTextSecondary)
                        
                        ZStack {
                            Circle()
                                .fill(Color.gray.opacity(0.1))
                                .frame(width: 36, height: 36)
                            
                            if day.isCompleted {
                                Circle()
                                    .fill(color)
                                    .frame(width: 36, height: 36)
                                
                                Image(systemName: "checkmark")
                                    .font(.caption)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            
            HStack {
                Text("\(progress.completedDays) of \(progress.totalDays) days")
                    .font(.caption)
                    .foregroundColor(.brandTextSecondary)
                
                Spacer()
                
                Text(progress.percentageText)
                    .font(.captionBold)
                    .foregroundColor(progress.isFlexibleStreakActive ? .brandAccent : .brandTextSecondary)
            }
        }
        .padding(16)
        .background(Color.brandCard)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    let progress = WeeklyProgress(
        weekStart: Date(),
        days: [
            WeeklyProgress.DayStatus(date: Date().adding(days: -6), isCompleted: true),
            WeeklyProgress.DayStatus(date: Date().adding(days: -5), isCompleted: true),
            WeeklyProgress.DayStatus(date: Date().adding(days: -4), isCompleted: false),
            WeeklyProgress.DayStatus(date: Date().adding(days: -3), isCompleted: true),
            WeeklyProgress.DayStatus(date: Date().adding(days: -2), isCompleted: true),
            WeeklyProgress.DayStatus(date: Date().adding(days: -1), isCompleted: false),
            WeeklyProgress.DayStatus(date: Date(), isCompleted: true)
        ],
        completionRate: 0.71,
        isFlexibleStreakActive: true,
        completedDays: 5,
        totalDays: 7
    )
    
    WeeklyCalendarView(progress: progress, color: .brandPrimary)
        .padding()
        .background(Color.brandBackground)
}
