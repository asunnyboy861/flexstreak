import Foundation

struct HabitTemplate: Identifiable, Codable {
    let id: UUID
    let name: String
    let icon: String
    let colorHex: String
    let frequency: HabitFrequency
    let timesPerWeek: Int
    let category: String
    let description: String
    let suggestedTime: String?
    
    init(
        id: UUID = UUID(),
        name: String,
        icon: String,
        colorHex: String,
        frequency: HabitFrequency = .daily,
        timesPerWeek: Int = 7,
        category: String,
        description: String,
        suggestedTime: String? = nil
    ) {
        self.id = id
        self.name = name
        self.icon = icon
        self.colorHex = colorHex
        self.frequency = frequency
        self.timesPerWeek = timesPerWeek
        self.category = category
        self.description = description
        self.suggestedTime = suggestedTime
    }
    
    func toHabit() -> Habit {
        var habit = Habit(
            name: name,
            icon: icon,
            colorHex: colorHex,
            frequency: frequency,
            timesPerWeek: timesPerWeek
        )
        
        if let time = suggestedTime {
            habit.reminderEnabled = true
            habit.reminderTime = parseTime(time)
        }
        
        return habit
    }
    
    private func parseTime(_ timeString: String) -> Date {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.date(from: timeString) ?? Date()
    }
}

enum HabitTemplateCategory: String, CaseIterable, Identifiable {
    case health = "Health"
    case fitness = "Fitness"
    case mindfulness = "Mindfulness"
    case productivity = "Productivity"
    case social = "Social"
    case learning = "Learning"
    case finance = "Finance"
    case creativity = "Creativity"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .health: return "heart.fill"
        case .fitness: return "figure.walk"
        case .mindfulness: return "brain.head.profile"
        case .productivity: return "checkmark.circle.fill"
        case .social: return "person.2.fill"
        case .learning: return "book.fill"
        case .finance: return "dollarsign.circle.fill"
        case .creativity: return "paintpalette.fill"
        }
    }
    
    var color: String {
        switch self {
        case .health: return "EF4444"
        case .fitness: return "F97316"
        case .mindfulness: return "8B5CF6"
        case .productivity: return "3B82F6"
        case .social: return "EC4899"
        case .learning: return "14B8A6"
        case .finance: return "10B981"
        case .creativity: return "F59E0B"
        }
    }
    
    var description: String {
        switch self {
        case .health: return "Physical and mental well-being"
        case .fitness: return "Exercise and movement"
        case .mindfulness: return "Meditation and reflection"
        case .productivity: return "Work and efficiency"
        case .social: return "Relationships and connections"
        case .learning: return "Skills and knowledge"
        case .finance: return "Money and savings"
        case .creativity: return "Art and expression"
        }
    }
}

struct HabitTemplates {
    static let all: [HabitTemplate] = [
        // Health
        HabitTemplate(name: "Morning Walk", icon: "figure.walk", colorHex: "F97316", frequency: .daily, category: "Fitness", description: "Start your day with a refreshing walk", suggestedTime: "07:00"),
        HabitTemplate(name: "Drink Water", icon: "drop.fill", colorHex: "3B82F6", frequency: .daily, category: "Health", description: "Stay hydrated throughout the day"),
        HabitTemplate(name: "Sleep Early", icon: "moon.fill", colorHex: "6366F1", frequency: .daily, category: "Health", description: "Go to bed before 10 PM", suggestedTime: "22:00"),
        HabitTemplate(name: "Healthy Breakfast", icon: "leaf.fill", colorHex: "22C55E", frequency: .daily, category: "Health", description: "Start your day with nutritious food", suggestedTime: "08:00"),
        HabitTemplate(name: "Take Vitamins", icon: "pill.fill", colorHex: "EC4899", frequency: .daily, category: "Health", description: "Daily vitamin supplements", suggestedTime: "09:00"),
        HabitTemplate(name: "Stretch", icon: "figure.flexibility", colorHex: "14B8A6", frequency: .daily, category: "Health", description: "Stretch for flexibility", suggestedTime: "07:30"),
        HabitTemplate(name: "Cook at Home", icon: "chef.hat.fill", colorHex: "F97316", frequency: .timesPerWeek, timesPerWeek: 4, category: "Health", description: "Prepare healthy meals"),
        HabitTemplate(name: "No Junk Food", icon: "xmark.circle.fill", colorHex: "EF4444", frequency: .weekdays, category: "Health", description: "Avoid processed foods on weekdays"),
        HabitTemplate(name: "Floss", icon: "mouth.fill", colorHex: "3B82F6", frequency: .daily, category: "Health", description: "Dental hygiene habit", suggestedTime: "22:30"),
        HabitTemplate(name: "Skin Care", icon: "sparkles", colorHex: "EC4899", frequency: .daily, category: "Health", description: "Morning and evening skincare routine"),
        
        // Fitness
        HabitTemplate(name: "Exercise", icon: "dumbbell.fill", colorHex: "EF4444", frequency: .timesPerWeek, timesPerWeek: 3, category: "Fitness", description: "Workout 3 times a week"),
        HabitTemplate(name: "Run", icon: "figure.run", colorHex: "F97316", frequency: .timesPerWeek, timesPerWeek: 3, category: "Fitness", description: "Go for a run"),
        HabitTemplate(name: "Yoga", icon: "figure.mind.and.body", colorHex: "8B5CF6", frequency: .daily, category: "Fitness", description: "Practice yoga for flexibility", suggestedTime: "06:30"),
        HabitTemplate(name: "Swimming", icon: "figure.pool.swim", colorHex: "3B82F6", frequency: .timesPerWeek, timesPerWeek: 2, category: "Fitness", description: "Swim for cardio"),
        HabitTemplate(name: "Cycling", icon: "bicycle", colorHex: "10B981", frequency: .timesPerWeek, timesPerWeek: 3, category: "Fitness", description: "Go cycling"),
        HabitTemplate(name: "Push-ups", icon: "figure.strengthtraining.traditional", colorHex: "EF4444", frequency: .daily, category: "Fitness", description: "Daily push-up routine"),
        HabitTemplate(name: "10K Steps", icon: "figure.walk", colorHex: "F97316", frequency: .daily, category: "Fitness", description: "Walk 10,000 steps daily"),
        
        // Mindfulness
        HabitTemplate(name: "Meditate", icon: "brain.head.profile", colorHex: "8B5CF6", frequency: .daily, category: "Mindfulness", description: "Practice mindfulness for 10 minutes", suggestedTime: "06:00"),
        HabitTemplate(name: "Journal", icon: "pencil", colorHex: "F59E0B", frequency: .daily, category: "Mindfulness", description: "Write in your journal daily", suggestedTime: "21:00"),
        HabitTemplate(name: "Gratitude", icon: "heart.fill", colorHex: "EC4899", frequency: .daily, category: "Mindfulness", description: "Write 3 things you're grateful for", suggestedTime: "21:30"),
        HabitTemplate(name: "Deep Breathing", icon: "wind", colorHex: "14B8A6", frequency: .daily, category: "Mindfulness", description: "5 minutes of deep breathing"),
        HabitTemplate(name: "Digital Detox", icon: "iphone.slash", colorHex: "6B7280", frequency: .daily, category: "Mindfulness", description: "No screens 1 hour before bed"),
        HabitTemplate(name: "Affirmations", icon: "bubble.left.and.bubble.right.fill", colorHex: "8B5CF6", frequency: .daily, category: "Mindfulness", description: "Positive self-talk", suggestedTime: "07:00"),
        
        // Productivity
        HabitTemplate(name: "No Social Media", icon: "app.badge.checkmark", colorHex: "6B7280", frequency: .weekdays, category: "Productivity", description: "Limit social media on weekdays"),
        HabitTemplate(name: "Plan Tomorrow", icon: "calendar.badge.clock", colorHex: "3B82F6", frequency: .daily, category: "Productivity", description: "Plan your next day", suggestedTime: "21:00"),
        HabitTemplate(name: "Deep Work", icon: "brain", colorHex: "6366F1", frequency: .weekdays, category: "Productivity", description: "2 hours of focused work"),
        HabitTemplate(name: "Inbox Zero", icon: "tray.fill", colorHex: "10B981", frequency: .weekdays, category: "Productivity", description: "Clear email inbox daily"),
        HabitTemplate(name: "Review Goals", icon: "target", colorHex: "EF4444", frequency: .timesPerWeek, timesPerWeek: 3, category: "Productivity", description: "Review and adjust goals"),
        HabitTemplate(name: "Morning Routine", icon: "sunrise.fill", colorHex: "F59E0B", frequency: .daily, category: "Productivity", description: "Complete morning routine", suggestedTime: "06:00"),
        
        // Learning
        HabitTemplate(name: "Read", icon: "book.fill", colorHex: "14B8A6", frequency: .daily, category: "Learning", description: "Read for at least 20 minutes", suggestedTime: "22:00"),
        HabitTemplate(name: "Learn Language", icon: "character.bubble.fill", colorHex: "EC4899", frequency: .timesPerWeek, timesPerWeek: 5, category: "Learning", description: "Practice a new language"),
        HabitTemplate(name: "Learn Skill", icon: "lightbulb.fill", colorHex: "F59E0B", frequency: .timesPerWeek, timesPerWeek: 3, category: "Learning", description: "Dedicate time to learn something new"),
        HabitTemplate(name: "Watch Educational Video", icon: "play.rectangle.fill", colorHex: "EF4444", frequency: .daily, category: "Learning", description: "Learn from video content"),
        HabitTemplate(name: "Practice Coding", icon: "chevron.left.forwardslash.chevron.right", colorHex: "3B82F6", frequency: .timesPerWeek, timesPerWeek: 5, category: "Learning", description: "Code for 30 minutes"),
        HabitTemplate(name: "Listen to Podcast", icon: "headphones", colorHex: "8B5CF6", frequency: .daily, category: "Learning", description: "Educational podcast"),
        
        // Social
        HabitTemplate(name: "Call Family", icon: "phone.fill", colorHex: "10B981", frequency: .weekends, category: "Social", description: "Stay connected with loved ones"),
        HabitTemplate(name: "Connect with Friends", icon: "person.2.fill", colorHex: "3B82F6", frequency: .timesPerWeek, timesPerWeek: 2, category: "Social", description: "Meet or call a friend"),
        HabitTemplate(name: "Date Night", icon: "heart.circle.fill", colorHex: "EC4899", frequency: .timesPerWeek, timesPerWeek: 1, category: "Social", description: "Quality time with partner"),
        HabitTemplate(name: "Network", icon: "network", colorHex: "6366F1", frequency: .timesPerWeek, timesPerWeek: 2, category: "Social", description: "Build professional relationships"),
        HabitTemplate(name: "Compliment Someone", icon: "hand.thumbsup.fill", colorHex: "F59E0B", frequency: .daily, category: "Social", description: "Spread positivity"),
        
        // Finance
        HabitTemplate(name: "Track Expenses", icon: "rectangle.and.pencil.and.ellipsis", colorHex: "10B981", frequency: .daily, category: "Finance", description: "Log daily spending", suggestedTime: "21:00"),
        HabitTemplate(name: "Save Money", icon: "banknote.fill", colorHex: "22C55E", frequency: .daily, category: "Finance", description: "Daily savings contribution"),
        HabitTemplate(name: "Review Budget", icon: "chart.pie.fill", colorHex: "3B82F6", frequency: .timesPerWeek, timesPerWeek: 1, category: "Finance", description: "Weekly budget review"),
        HabitTemplate(name: "No Impulse Buy", icon: "cart.fill", colorHex: "EF4444", frequency: .daily, category: "Finance", description: "Avoid unnecessary purchases"),
        HabitTemplate(name: "Investment Check", icon: "chart.line.uptrend.xyaxis", colorHex: "6366F1", frequency: .timesPerWeek, timesPerWeek: 2, category: "Finance", description: "Review investments"),
        
        // Creativity
        HabitTemplate(name: "Draw/Sketch", icon: "pencil.tip", colorHex: "F59E0B", frequency: .daily, category: "Creativity", description: "Daily drawing practice"),
        HabitTemplate(name: "Write", icon: "textformat", colorHex: "8B5CF6", frequency: .daily, category: "Creativity", description: "Creative writing", suggestedTime: "20:00"),
        HabitTemplate(name: "Photography", icon: "camera.fill", colorHex: "EC4899", frequency: .timesPerWeek, timesPerWeek: 3, category: "Creativity", description: "Take creative photos"),
        HabitTemplate(name: "Play Music", icon: "music.note", colorHex: "EF4444", frequency: .daily, category: "Creativity", description: "Practice an instrument"),
        HabitTemplate(name: "Craft/DIY", icon: "hammer.fill", colorHex: "F97316", frequency: .timesPerWeek, timesPerWeek: 2, category: "Creativity", description: "Work on craft projects"),
        HabitTemplate(name: "Learn Recipe", icon: "book.closed.fill", colorHex: "22C55E", frequency: .timesPerWeek, timesPerWeek: 1, category: "Creativity", description: "Try a new recipe")
    ]
    
    static func byCategory(_ category: HabitTemplateCategory) -> [HabitTemplate] {
        all.filter { $0.category == category.rawValue }
    }
    
    static var categories: [HabitTemplateCategory] {
        HabitTemplateCategory.allCases
    }
    
    static func search(_ query: String) -> [HabitTemplate] {
        let lowercasedQuery = query.lowercased()
        return all.filter {
            $0.name.lowercased().contains(lowercasedQuery) ||
            $0.description.lowercased().contains(lowercasedQuery) ||
            $0.category.lowercased().contains(lowercasedQuery)
        }
    }
}
