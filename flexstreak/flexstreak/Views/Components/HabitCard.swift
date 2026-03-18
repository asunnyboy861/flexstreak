import SwiftUI

struct HabitCard: View {
    let habit: Habit
    let isCompleted: Bool
    let streakWeeks: Int
    let onTap: () -> Void
    
    @State private var scale: CGFloat = 1.0
    
    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                scale = 0.95
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    scale = 1.0
                }
                onTap()
            }
        }) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(isCompleted ? habit.color : Color.gray.opacity(0.1))
                        .frame(width: 56, height: 56)
                    
                    if isCompleted {
                        Image(systemName: "checkmark")
                            .font(.title2)
                            .foregroundColor(.white)
                    } else {
                        Image(systemName: habit.icon)
                            .font(.title2)
                            .foregroundColor(habit.color)
                    }
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(habit.name)
                        .font(.titleMedium)
                        .foregroundColor(.brandText)
                        .strikethrough(isCompleted)
                    
                    if streakWeeks > 0 {
                        HStack(spacing: 4) {
                            Image(systemName: "flame.fill")
                                .font(.caption)
                                .foregroundColor(.orange)
                            
                            Text("\(streakWeeks) week streak")
                                .font(.caption)
                                .foregroundColor(.brandTextSecondary)
                        }
                    } else {
                        Text("Tap to complete")
                            .font(.caption)
                            .foregroundColor(.brandTextSecondary)
                    }
                }
                
                Spacer()
                
                if !isCompleted {
                    Image(systemName: "circle")
                        .font(.title2)
                        .foregroundColor(.gray.opacity(0.3))
                }
            }
            .padding(16)
            .background(Color.brandCard)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
        .scaleEffect(scale)
    }
}

#Preview {
    VStack(spacing: 16) {
        HabitCard(
            habit: Habit(name: "Morning Walk", icon: "figure.walk", colorHex: "6366F1"),
            isCompleted: false,
            streakWeeks: 3,
            onTap: {}
        )
        
        HabitCard(
            habit: Habit(name: "Read 20 min", icon: "book.fill", colorHex: "8B5CF6"),
            isCompleted: true,
            streakWeeks: 5,
            onTap: {}
        )
    }
    .padding()
    .background(Color.brandBackground)
}
