import SwiftUI

struct CelebrationView: View {
    let habitName: String
    let onDismiss: () -> Void
    
    @State private var scale: CGFloat = 0.5
    @State private var opacity: Double = 0
    @State private var confettiOffset: CGFloat = 0
    
    private let messages = [
        "Great job! 🎉",
        "You're crushing it! 💪",
        "Another step forward! 🚀",
        "Keep that momentum! ⭐",
        "You showed up today! 🌟",
        "Progress is progress! 📈",
        "One day at a time! 🌅"
    ]
    
    private var randomMessage: String {
        messages.randomElement() ?? "Great job! 🎉"
    }
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    dismissView()
                }
            
            VStack(spacing: 24) {
                ZStack {
                    ForEach(0..<12, id: \.self) { index in
                        Circle()
                            .fill(Color.habitColors[index % Color.habitColors.count].1.color)
                            .frame(width: 12, height: 12)
                            .offset(
                                x: CGFloat.random(in: -100...100),
                                y: confettiOffset + CGFloat.random(in: -50...50)
                            )
                            .opacity(opacity)
                    }
                }
                .frame(height: 100)
                
                VStack(spacing: 12) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 64))
                        .foregroundColor(.brandAccent)
                    
                    Text(randomMessage)
                        .font(.titleLarge)
                        .foregroundColor(.brandText)
                        .multilineTextAlignment(.center)
                    
                    Text(habitName)
                        .font(.bodyMedium)
                        .foregroundColor(.brandTextSecondary)
                }
                .padding(32)
                .background(Color.brandCard)
                .cornerRadius(24)
                .shadow(color: Color.black.opacity(0.15), radius: 20, x: 0, y: 10)
                .scaleEffect(scale)
                .opacity(opacity)
                
                Button(action: dismissView) {
                    Text("Continue")
                        .font(.titleMedium)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.brandPrimary)
                        .cornerRadius(12)
                }
                .padding(.horizontal, 32)
                .opacity(opacity)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                scale = 1.0
                opacity = 1
            }
            
            withAnimation(.easeOut(duration: 0.8).delay(0.2)) {
                confettiOffset = -80
            }
        }
    }
    
    private func dismissView() {
        withAnimation(.easeOut(duration: 0.2)) {
            scale = 0.8
            opacity = 0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            onDismiss()
        }
    }
}

#Preview {
    CelebrationView(habitName: "Morning Walk", onDismiss: {})
}

private extension String {
    var color: Color {
        Color(hex: self)
    }
}
