import SwiftUI

struct EmptyStateView: View {
    let icon: String
    let title: String
    let subtitle: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 48))
                .foregroundColor(.brandTextSecondary.opacity(0.5))
            
            VStack(spacing: 8) {
                Text(title)
                    .font(.titleMedium)
                    .foregroundColor(.brandText)
                
                Text(subtitle)
                    .font(.bodyMedium)
                    .foregroundColor(.brandTextSecondary)
                    .multilineTextAlignment(.center)
            }
            
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .font(.titleMedium)
                        .foregroundColor(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.brandPrimary)
                        .cornerRadius(12)
                }
                .padding(.top, 8)
            }
        }
        .padding(32)
    }
}

#Preview {
    EmptyStateView(
        icon: "plus.circle",
        title: "No Habits Yet",
        subtitle: "Add your first habit to start building your streak",
        actionTitle: "Add Habit",
        action: {}
    )
    .background(Color.brandBackground)
}
