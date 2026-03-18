import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @StateObject private var achievementService = AchievementService.shared
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    
    var body: some View {
        Group {
            if hasCompletedOnboarding {
                mainTabView
            } else {
                OnboardingView()
            }
        }
    }
    
    private var mainTabView: some View {
        TabView(selection: $selectedTab) {
            TodayView()
                .tabItem {
                    Image(systemName: "sun.max.fill")
                    Text("Today")
                }
                .tag(0)
            
            HabitListView()
                .tabItem {
                    Image(systemName: "list.bullet")
                    Text("Habits")
                }
                .tag(1)
            
            StatisticsView()
                .tabItem {
                    Image(systemName: "chart.bar.fill")
                    Text("Progress")
                }
                .tag(2)
            
            AchievementsView()
                .tabItem {
                    Image(systemName: "trophy.fill")
                    Text("Awards")
                }
                .tag(3)
            
            SettingsView()
                .tabItem {
                    Image(systemName: "gearshape.fill")
                    Text("Settings")
                }
                .tag(4)
        }
        .tint(.brandPrimary)
        .onAppear {
            NotificationService.shared.requestAuthorization()
        }
        .sheet(item: $achievementService.recentlyUnlocked) { achievement in
            AchievementUnlockView(achievement: achievement)
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    ContentView()
}
