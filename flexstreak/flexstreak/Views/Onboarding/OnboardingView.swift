import SwiftUI

struct OnboardingPage {
    let icon: String
    let title: String
    let description: String
    let backgroundColor: Color
}

struct OnboardingView: View {
    @State private var currentPage = 0
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    
    private let pages: [OnboardingPage] = [
        OnboardingPage(
            icon: "flame.fill",
            title: "Flexible Streaks",
            description: "Don't start over when you miss a day. We celebrate progress, not perfection.",
            backgroundColor: Color(hex: "6366F1")
        ),
        OnboardingPage(
            icon: "brain.head.profile",
            title: "ADHD Friendly",
            description: "Designed for how your brain works. Simple, encouraging, and judgment-free.",
            backgroundColor: Color(hex: "8B5CF6")
        ),
        OnboardingPage(
            icon: "heart.fill",
            title: "Start Today",
            description: "Add your first habit and begin your journey to lasting change.",
            backgroundColor: Color(hex: "10B981")
        )
    ]
    
    var body: some View {
        VStack {
            TabView(selection: $currentPage) {
                ForEach(0..<pages.count, id: \.self) { index in
                    OnboardingPageView(page: pages[index])
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            
            VStack(spacing: 20) {
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentPage ? Color.white : Color.white.opacity(0.5))
                            .frame(width: 8, height: 8)
                    }
                }
                
                Button(action: completeOnboarding) {
                    Text(currentPage == pages.count - 1 ? "Get Started" : "Next")
                        .font(.headline)
                        .foregroundColor(Color(hex: "6366F1"))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.white)
                        .cornerRadius(12)
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
        .background(pages[currentPage].backgroundColor.ignoresSafeArea())
    }
    
    private func completeOnboarding() {
        withAnimation(.easeInOut(duration: 0.3)) {
            hasCompletedOnboarding = true
        }
    }
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            Image(systemName: page.icon)
                .font(.system(size: 80))
                .foregroundColor(.white)
            
            VStack(spacing: 16) {
                Text(page.title)
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                
                Text(page.description)
                    .font(.system(size: 17, weight: .regular, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            Spacer()
            Spacer()
        }
    }
}

#Preview {
    OnboardingView()
}
