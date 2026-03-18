import Foundation
import UserNotifications

final class NotificationService: ObservableObject {
    static let shared = NotificationService()
    
    @Published var isAuthorized = false
    
    private init() {}
    
    func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { [weak self] granted, _ in
            DispatchQueue.main.async {
                self?.isAuthorized = granted
            }
        }
    }
    
    func checkAuthorizationStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { [weak self] settings in
            DispatchQueue.main.async {
                self?.isAuthorized = settings.authorizationStatus == .authorized
            }
        }
    }
    
    func scheduleReminder(for habit: Habit) {
        guard habit.reminderEnabled, let reminderTime = habit.reminderTime else { return }
        
        let motivationalMessages = [
            "Great opportunity for \(habit.name)! 🌟",
            "Your future self will thank you for \(habit.name) 💪",
            "Time for \(habit.name)! You've got this ✨",
            "A small step for \(habit.name), a big leap for you 🚀",
            "Ready to shine with \(habit.name)? ⭐"
        ]
        
        let content = UNMutableNotificationContent()
        content.title = "FlexStreak"
        content.body = motivationalMessages.randomElement() ?? "Time for \(habit.name)"
        content.sound = .default
        content.badge = 1
        
        let calendar = Calendar.current
        var dateComponents = calendar.dateComponents([.hour, .minute], from: reminderTime)
        
        switch habit.frequency {
        case .daily:
            let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
            let request = UNNotificationRequest(identifier: habit.id.uuidString, content: content, trigger: trigger)
            UNUserNotificationCenter.current().add(request)
            
        case .weekdays:
            for weekday in 2...6 {
                dateComponents.weekday = weekday
                let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                let request = UNNotificationRequest(identifier: "\(habit.id.uuidString)-\(weekday)", content: content, trigger: trigger)
                UNUserNotificationCenter.current().add(request)
            }
            
        case .weekends:
            for weekday in [1, 7] {
                dateComponents.weekday = weekday
                let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                let request = UNNotificationRequest(identifier: "\(habit.id.uuidString)-\(weekday)", content: content, trigger: trigger)
                UNUserNotificationCenter.current().add(request)
            }
            
        case .timesPerWeek:
            let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
            let request = UNNotificationRequest(identifier: habit.id.uuidString, content: content, trigger: trigger)
            UNUserNotificationCenter.current().add(request)
        }
    }
    
    func cancelReminder(for habit: Habit) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [habit.id.uuidString])
        
        for weekday in 1...7 {
            UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["\(habit.id.uuidString)-\(weekday)"])
        }
    }
    
    func updateReminder(for habit: Habit) {
        cancelReminder(for: habit)
        if habit.reminderEnabled {
            scheduleReminder(for: habit)
        }
    }
}
