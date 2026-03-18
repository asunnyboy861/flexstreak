import Foundation
import SwiftUI

struct MilestoneCelebration: Identifiable {
    let id = UUID()
    let streakWeeks: Int
    let title: String
    let message: String
    let icon: String
    
    static func check(streakWeeks: Int) -> MilestoneCelebration? {
        let milestones: [(Int, String, String, String)] = [
            (1, "First Week!", "You've started your journey! 🌱", "star.fill"),
            (4, "One Month!", "Amazing dedication for 4 weeks! 🌟", "star.fill"),
            (8, "Two Months!", "You're building lasting habits! 💪", "trophy.fill"),
            (12, "Three Months!", "A quarter of a year! 🎉", "trophy.fill"),
            (26, "Half Year!", "Incredible 6-month streak! 🏆", "crown.fill"),
            (52, "One Year!", "You've mastered this habit! 👑", "crown.fill")
        ]
        
        for milestone in milestones {
            if streakWeeks >= milestone.0 {
                return MilestoneCelebration(
                    streakWeeks: streakWeeks,
                    title: milestone.1,
                    message: milestone.2,
                    icon: milestone.3
                )
            }
        }
        
        return nil
    }
}

final class CelebrationService {
    static let shared = CelebrationService()
    
    private init() {}
    
    func showMilestoneCelebration(for streakWeeks: Int) -> MilestoneCelebration? {
        return MilestoneCelebration.check(streakWeeks: streakWeeks)
    }
    
    func checkAndTriggerCelebration(
        habit: Habit,
        previousStreak: Int,
        newStreak: Int
    ) -> MilestoneCelebration? {
        guard newStreak > previousStreak else { return nil }
        
        let milestone = MilestoneCelebration.check(streakWeeks: newStreak)
        return milestone
    }
}

struct MilestoneCelebrationView: View {
    let celebration: MilestoneCelebration
    let onDismiss: () -> Void
    
    @State private var scale: CGFloat = 0.5
    @State private var opacity: Double = 0
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.5)
                .ignoresSafeArea()
                .onTapGesture {
                    dismissView()
                }
            
            VStack(spacing: 24) {
                VStack(spacing: 16) {
                    Image(systemName: celebration.icon)
                        .font(.system(size: 64))
                        .foregroundColor(.yellow)
                    
                    Text(celebration.title)
                        .font(.displayLarge)
                        .foregroundColor(.brandText)
                    
                    Text(celebration.message)
                        .font(.bodyLarge)
                        .foregroundColor(.brandTextSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                }
                .padding(32)
                .background(Color.brandCard)
                .cornerRadius(24)
                .shadow(color: Color.black.opacity(0.2), radius: 20, x: 0, y: 10)
                .scaleEffect(scale)
                .opacity(opacity)
                
                Button(action: dismissView) {
                    Text("Awesome!")
                        .font(.titleMedium)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.brandPrimary)
                        .cornerRadius(12)
                }
                .padding(.horizontal, 48)
                .opacity(opacity)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                scale = 1.0
                opacity = 1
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
