import SwiftUI

struct StreakBadge: View {
    let weeks: Int
    let isBest: Bool
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: isBest ? "trophy.fill" : "flame.fill")
                .font(.subheadline)
                .foregroundColor(isBest ? .yellow : .orange)
            
            Text("\(weeks) week\(weeks == 1 ? "" : "s")")
                .font(.captionBold)
                .foregroundColor(.brandText)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(
            Capsule()
                .fill(isBest ? Color.yellow.opacity(0.15) : Color.orange.opacity(0.15))
        )
    }
}

struct StatItem: View {
    let value: Int
    let label: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.titleLarge)
                .fontWeight(.bold)
                .foregroundColor(color)
            
            Text(label)
                .font(.caption)
                .foregroundColor(.brandTextSecondary)
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        StreakBadge(weeks: 3, isBest: false)
        StreakBadge(weeks: 12, isBest: true)
        
        HStack(spacing: 24) {
            StatItem(value: 5, label: "Done", color: .brandAccent)
            StatItem(value: 3, label: "Week Streak", color: .brandPrimary)
            StatItem(value: 2, label: "Remaining", color: .brandWarning)
        }
    }
    .padding()
    .background(Color.brandBackground)
}
