# FlexStreak - US Market Development Guide

**Document Version**: 1.0  
**Target Market**: United States  
**Language**: English (US)  
**Platform**: iOS 16+ (Native Swift/SwiftUI)  
**Generated Date**: March 16, 2026  

---

## Table of Contents

1. [Executive Summary](#1-executive-summary)
2. [Market Analysis & Competitor Research](#2-market-analysis--competitor-research)
3. [GitHub Projects for Reference](#3-github-projects-for-reference)
4. [Product Differentiation Strategy](#4-product-differentiation-strategy)
5. [UI/UX Design Guidelines](#5-uiux-design-guidelines)
6. [Technical Architecture](#6-technical-architecture)
7. [Implementation Workflow](#7-implementation-workflow)
8. [Code Generation Rules](#8-code-generation-rules)
9. [Testing & Acceptance Criteria](#9-testing--acceptance-criteria)
10. [Apple App Store Compliance](#10-apple-app-store-compliance)
11. [Development Timeline](#11-development-timeline)

---

## 1. Executive Summary

### 1.1 Product Vision

**FlexStreak** is an ADHD-friendly habit tracking application designed specifically for the US market. The core philosophy is **"Celebrate Progress, Not Perfection"** - replacing punitive streak-breaking mechanics with a flexible, encouraging approach that supports neurodivergent users.

### 1.2 Core Value Proposition

| Feature | Traditional Apps | FlexStreak |
|---------|-----------------|------------|
| Streak System | Break on single miss | Flexible weekly threshold (70%) |
| User Feedback | Punitive (red X's, zero reset) | Positive (celebrations, progress focus) |
| Interface | Complex, feature-heavy | Minimalist, ADHD-optimized |
| Target User | General population | ADHD/neurodivergent-focused |
| Pricing | Subscription-heavy | Free tier + reasonable Pro upgrade |

### 1.3 Target Market Size

- **US ADHD Adults**: 15+ million diagnosed
- **Global ADHD Population**: 366+ million
- **US Habit Tracker Market**: $1.2+ billion (2025)
- **Annual Growth Rate**: 8.5%
- **Target User Pay Rate**: 15-25% (health apps)

---

## 2. Market Analysis & Competitor Research

### 2.1 Primary Competitors

#### Streaks (by Crunchy Bagel)
- **Rating**: 4.8/5 (27K+ reviews)
- **Price**: $5.99 one-time
- **Strengths**: Apple Design Award winner, excellent Apple Watch integration, HealthKit sync
- **Weaknesses**: Streak breaks on single miss, punitive for ADHD users
- **Market Position**: Premium, Apple ecosystem focused

#### Habitify
- **Rating**: 4.4/5
- **Price**: Free + Subscription ($4.99/month)
- **Strengths**: Cross-platform, comprehensive features
- **Weaknesses**: Interface complexity, subscription fatigue, cognitive overload

#### Habitica
- **Rating**: 4.5/5
- **Price**: Free + In-app purchases
- **Strengths**: Gamification appeal
- **Weaknesses**: RPG elements add cognitive burden, distracting for ADHD users

#### Done
- **Rating**: 4.3/5
- **Price**: $4.99 one-time
- **Strengths**: Simple interface
- **Weaknesses**: Limited flexibility, no ADHD-specific features

#### Tiimo
- **Rating**: 4.7/5
- **Price**: $59.99/year subscription
- **Strengths**: ADHD-focused design, visual scheduling
- **Weaknesses**: Expensive, feature overload

### 2.2 Competitive Feature Matrix

| Feature | Streaks | Habitify | Habitica | Done | Tiimo | FlexStreak |
|---------|---------|----------|----------|------|-------|------------|
| Flexible Streaks | ❌ | ❌ | ❌ | ❌ | ✅ | ✅✅ |
| ADHD-Friendly UI | ❌ | ❌ | ❌ | ⚠️ | ✅ | ✅✅ |
| Minimal Interface | ✅ | ❌ | ❌ | ✅ | ⚠️ | ✅✅ |
| HealthKit Integration | ✅ | ✅ | ❌ | ❌ | ✅ | ✅ |
| Positive Reinforcement | ⚠️ | ⚠️ | ⚠️ | ⚠️ | ✅ | ✅✅ |
| Free Tier | ❌ | ✅ | ✅ | ❌ | ❌ | ✅ |
| No Ads | ✅ | ❌ | ❌ | ✅ | ✅ | ✅ |
| Apple Watch | ✅ | ✅ | ❌ | ✅ | ✅ | ✅ |
| Smart Reminders | ⚠️ | ⚠️ | ⚠️ | ⚠️ | ✅ | ✅ |

### 2.3 Market Gap Analysis

**Identified Opportunities:**

1. **No dedicated ADHD-friendly iOS habit tracker** - Existing apps punish users for missing days
2. **Flexible streak concept underutilized** - Only Loop (Android) implements this well
3. **Price accessibility** - Tiimo is expensive; free options are ad-supported
4. **Cognitive load reduction** - Most apps add features rather than simplify

---

## 3. GitHub Projects for Reference

### 3.1 Loop Habit Tracker (Primary Reference)

```
Repository: https://github.com/iSoron/uhabits
Stars: 7,500+
License: GPLv3 (Algorithm reference only - must rewrite)
Platform: Android (Kotlin)
Local Path: /github-projects/loop-habit-tracker/
```

**Key Learnings to Implement:**

1. **Habit Score Algorithm** - Non-punitive scoring system
2. **Flexible frequency support** - Daily, weekly, custom schedules
3. **Minimal UI philosophy** - Focus on essential interactions
4. **Local-first data architecture** - Privacy-preserving design

**Algorithm Reference (Flexible Streak Calculation):**

```swift
// Convert from Kotlin concept to Swift implementation
// Original: Loop uses a score-based system that doesn't reset to zero

// Swift implementation concept:
func calculateFlexibleStreak(completions: [Date], threshold: Double = 0.70) -> Int {
    let calendar = Calendar.current
    var streakWeeks = 0
    var currentDate = Date()
    
    while true {
        let weekRange = calendar.weekRange(for: currentDate)
        let weekCompletions = completions.filter { weekRange.contains($0) }
        let completionRate = Double(weekCompletions.count) / 7.0
        
        if completionRate >= threshold {
            streakWeeks += 1
            currentDate = calendar.date(byAdding: .weekOfYear, value: -1, to: currentDate)!
        } else {
            break
        }
    }
    
    return streakWeeks
}
```

### 3.2 Additional Reference Projects

| Project | URL | License | Use Case |
|---------|-----|---------|----------|
| OpenHabitTracker | github.com/AniketSindhu/OpenHabitTracker | MIT | Cross-platform architecture |
| SwiftUI-HabitTracker | Search GitHub | Various | Native iOS patterns |

### 3.3 License Compliance Strategy

| License Type | Commercial Use | Must Open Source | Recommendation |
|--------------|----------------|------------------|----------------|
| MIT | ✅ | ❌ | ⭐⭐⭐⭐⭐ Preferred |
| Apache 2.0 | ✅ | ❌ | ⭐⭐⭐⭐⭐ Preferred |
| BSD | ✅ | ❌ | ⭐⭐⭐⭐⭐ Preferred |
| GPLv3 | ✅ | ✅ | ⭐⭐ Reference only, rewrite |
| AGPLv3 | ⚠️ | ✅ | ⭐ Avoid |

**Strategy**: Reference Loop's algorithm design, implement in native Swift with original code.

---

## 4. Product Differentiation Strategy

### 4.1 Core Differentiator: Flexible Streak System

#### Traditional Streak Model (Problem)
```
Day 1 ✅ → Day 2 ✅ → Day 3 ❌ → STREAK RESET TO ZERO
Result: User feels failure, abandons app
```

#### FlexStreak Model (Solution)
```
Day 1 ✅ → Day 2 ✅ → Day 3 ❌ → Day 4 ✅ → Day 5 ✅ → Day 6 ✅ → Day 7 ✅
Weekly Rate: 6/7 = 86% ≥ 70% threshold → STREAK CONTINUES
Result: User sees progress, stays motivated
```

### 4.2 Feature Specifications

#### Phase 1: MVP Features (Weeks 1-3)

| Feature | Priority | Complexity | Dependencies |
|---------|----------|------------|--------------|
| Habit CRUD Operations | P0 | Low | Core Data |
| Flexible Streak Algorithm | P0 | Medium | None |
| Today View | P0 | Medium | SwiftUI |
| Local Data Persistence | P0 | Low | Core Data |
| Basic Notifications | P0 | Low | UserNotifications |
| Completion Animations | P1 | Low | SwiftUI Animations |
| Weekly Progress Report | P1 | Medium | Charts Framework |

#### Phase 2: Enhanced Features (Weeks 4-5)

| Feature | Priority | Complexity | Dependencies |
|---------|----------|------------|--------------|
| HealthKit Integration | P1 | Medium | HealthKit |
| iCloud Sync | P1 | Medium | CloudKit |
| Habit Templates | P2 | Low | Asset Catalog |
| Smart Reminders | P2 | Medium | Core ML (optional) |
| Home Screen Widgets | P2 | Medium | WidgetKit |
| Apple Watch App | P2 | High | watchOS SDK |

### 4.3 Data Model Design

```swift
// MARK: - Core Data Models

struct Habit: Identifiable, Codable {
    let id: UUID
    var name: String
    var icon: String
    var colorHex: String
    var frequency: HabitFrequency
    var reminderTime: Date?
    var createdAt: Date
    var completions: [HabitCompletion]
    var flexibleStreakWeeks: Int
    var bestStreakWeeks: Int
    var notes: String?
}

struct HabitCompletion: Identifiable, Codable {
    let id: UUID
    let habitId: UUID
    let completedAt: Date
    var notes: String?
}

enum HabitFrequency: Codable, CaseIterable {
    case daily
    case weekdays
    case weekends
    case custom(days: [Int])
    case timesPerWeek(count: Int)
}

struct WeeklyProgress {
    let weekStart: Date
    let days: [DayStatus]
    let completionRate: Double
    let isFlexibleStreakActive: Bool
    
    struct DayStatus {
        let date: Date
        let isCompleted: Bool
    }
}
```

---

## 5. UI/UX Design Guidelines

### 5.1 Design Philosophy

**Core Principles for ADHD-Friendly Design:**

1. **Visual Prominence** - Impossible to ignore, always visible
2. **Radical Simplicity** - Maximum 3 habits initially, expand gradually
3. **Built-in Flexibility** - Partial completion counts, no binary pass/fail
4. **Dopamine Hooks** - Celebrations, colors, instant feedback
5. **Minimal Friction** - One-tap completion, no navigation required

### 5.2 Color System (US Market Preferences)

```swift
// Primary Brand Colors
extension Color {
    static let brandPrimary = Color(hex: "6366F1")      // Indigo - Trust, calm
    static let brandSecondary = Color(hex: "8B5CF6")    // Purple - Creativity
    static let brandAccent = Color(hex: "10B981")       // Emerald - Success, growth
    static let brandWarning = Color(hex: "F59E0B")      // Amber - Attention (not red)
    static let brandBackground = Color(hex: "FAFAFA")   // Light gray - Clean
    static let brandCard = Color(hex: "FFFFFF")         // White - Clarity
}

// Habit Category Colors
extension Color {
    static let healthHabit = Color(hex: "EF4444")       // Red - Health
    static let fitnessHabit = Color(hex: "F97316")      // Orange - Fitness
    static let mindfulnessHabit = Color(hex: "8B5CF6")  // Purple - Mindfulness
    static let productivityHabit = Color(hex: "3B82F6") // Blue - Productivity
    static let socialHabit = Color(hex: "EC4899")       // Pink - Social
    static let learningHabit = Color(hex: "14B8A6")     // Teal - Learning
}
```

### 5.3 Typography System

```swift
// SF Pro (System Font) - Native iOS feel
extension Font {
    static let displayLarge = Font.system(size: 34, weight: .bold, design: .rounded)
    static let displayMedium = Font.system(size: 28, weight: .bold, design: .rounded)
    static let titleLarge = Font.system(size: 22, weight: .semibold, design: .rounded)
    static let titleMedium = Font.system(size: 18, weight: .semibold, design: .rounded)
    static let bodyLarge = Font.system(size: 17, weight: .regular, design: .rounded)
    static let bodyMedium = Font.system(size: 15, weight: .regular, design: .rounded)
    static let caption = Font.system(size: 13, weight: .regular, design: .rounded)
}
```

### 5.4 Screen Specifications

#### 5.4.1 Today View (Main Screen)

```
┌─────────────────────────────────────┐
│  Good Morning, Alex                 │
│  Your Habits                        │
│  ─────────────────────────────────  │
│                                     │
│  ┌─────────────────────────────┐   │
│  │     ◯ 75%                   │   │
│  │   Today's Progress          │   │
│  │   3 of 4 done               │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🏃 Morning Walk        ◯ →  │   │
│  │    3 week streak              │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 📚 Read 20 min         ✓    │   │
│  │    Completed!                 │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 💧 Drink water         ✓    │   │
│  │    Completed!                 │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🧘 Meditate           ◯ →   │   │
│  │    Tap to complete            │   │
│  └─────────────────────────────┘   │
│                                     │
│  [Today] [Habits] [Progress] [More] │
└─────────────────────────────────────┘
```

#### 5.4.2 Habit Detail View

```
┌─────────────────────────────────────┐
│  ← Back          Edit               │
│  ─────────────────────────────────  │
│                                     │
│  🏃 Morning Walk                    │
│  ─────────────────────────────────  │
│                                     │
│  ┌─────────────────────────────┐   │
│  │   3                         │   │
│  │   Week Streak               │   │
│  │   Best: 5 weeks             │   │
│  └─────────────────────────────┘   │
│                                     │
│  This Week                          │
│  ┌───┬───┬───┬───┬───┬───┬───┐    │
│  │ M │ T │ W │ T │ F │ S │ S │    │
│  ├───┼───┼───┼───┼───┼───┼───┤    │
│  │ ✓ │ ✓ │ ✓ │ ✓ │ ✓ │   │   │    │
│  └───┴───┴───┴───┴───┴───┴───┘    │
│                                     │
│  71% this week - Streak active! 🎉  │
│                                     │
│  Reminder: 7:00 AM daily            │
│                                     │
│  ─────────────────────────────────  │
│  History                            │
│  [Calendar Heat Map View]           │
│                                     │
└─────────────────────────────────────┘
```

### 5.5 Animation Specifications

```swift
// Completion Celebration Animation
struct CompletionAnimation {
    static let duration: Double = 0.6
    static let springResponse: Double = 0.35
    static let dampingFraction: Double = 0.7
    
    // Scale bounce on tap
    static func scaleEffect(isCompleted: Bool) -> some View {
        EmptyView()
            .scaleEffect(isCompleted ? 1.1 : 1.0)
            .animation(.spring(response: springResponse, dampingFraction: dampingFraction), value: isCompleted)
    }
    
    // Confetti on streak milestone
    static func confetti(for streakWeeks: Int) -> some View {
        // Show confetti at 1, 4, 12, 24, 52 weeks
        let milestones = [1, 4, 12, 24, 52]
        // Implementation with particle system
        return EmptyView()
    }
}
```

### 5.6 Accessibility Requirements

| Requirement | Implementation |
|-------------|----------------|
| VoiceOver | All elements labeled, semantic grouping |
| Dynamic Type | Support up to AX5 (accessibility sizes) |
| Color Contrast | WCAG AA minimum (4.5:1 for text) |
| Reduce Motion | Alternative static feedback |
| Haptic Feedback | Success/error vibrations |
| Switch Control | Full navigation support |

---

## 6. Technical Architecture

### 6.1 Project Structure

```
FlexStreak/
├── App/
│   ├── FlexStreakApp.swift           // @main entry point
│   ├── AppDelegate.swift             // App lifecycle
│   └── ContentView.swift             // Root view
│
├── Models/
│   ├── Habit.swift                   // Habit entity
│   ├── HabitCompletion.swift         // Completion record
│   ├── WeeklyProgress.swift          // Progress model
│   └── HabitFrequency.swift          // Frequency enum
│
├── ViewModels/
│   ├── TodayViewModel.swift          // Today screen logic
│   ├── HabitListViewModel.swift      // Habit list logic
│   ├── HabitDetailViewModel.swift    // Detail view logic
│   ├── StatisticsViewModel.swift     // Stats logic
│   └── SettingsViewModel.swift       // Settings logic
│
├── Views/
│   ├── Main/
│   │   ├── TodayView.swift           // Main today screen
│   │   ├── HabitListView.swift       // All habits list
│   │   ├── StatisticsView.swift      // Progress charts
│   │   └── SettingsView.swift        // App settings
│   │
│   ├── Habit/
│   │   ├── HabitDetailView.swift     // Single habit detail
│   │   ├── HabitFormView.swift       // Create/edit habit
│   │   └── HabitTemplateView.swift   // Template selection
│   │
│   └── Components/
│       ├── HabitCard.swift           // Habit card component
│       ├── ProgressRing.swift        // Circular progress
│       ├── WeeklyCalendarView.swift  // Week view
│       ├── CelebrationView.swift     // Completion animation
│       └── StreakBadge.swift         // Streak indicator
│
├── Services/
│   ├── DataService.swift             // Core Data operations
│   ├── NotificationService.swift     // Push notifications
│   ├── HealthKitService.swift        // HealthKit integration
│   ├── CloudKitService.swift         // iCloud sync
│   └── FlexibleStreakCalculator.swift // Core algorithm
│
├── Extensions/
│   ├── Date+Extensions.swift         // Date helpers
│   ├── Color+Extensions.swift        // Color utilities
│   ├── View+Extensions.swift         // View modifiers
│   └── Animation+Extensions.swift    // Custom animations
│
├── Resources/
│   ├── Assets.xcassets/              // Images, colors, icons
│   ├── Localizable.strings           // Localization
│   └── HabitTemplates.json           // Pre-built templates
│
├── Tests/
│   ├── FlexStreakTests.swift         // Unit tests
│   ├── FlexibleStreakTests.swift     // Algorithm tests
│   └── FlexStreakUITests.swift       // UI tests
│
└── Widgets/
    ├── FlexStreakWidget.swift        // Home screen widget
    └── FlexStreakWidgetBundle.swift  // Widget bundle
```

### 6.2 Technology Stack

| Layer | Technology | Purpose |
|-------|------------|---------|
| UI Framework | SwiftUI | Declarative UI, iOS 16+ |
| Architecture | MVVM + Combine | Separation of concerns |
| Local Storage | Core Data | Persistent storage |
| Cloud Sync | CloudKit | iCloud synchronization |
| Health Data | HealthKit | Health app integration |
| Notifications | UserNotifications | Local push notifications |
| Widgets | WidgetKit | Home screen widgets |
| Charts | Swift Charts | Progress visualization |
| Animations | SwiftUI + Lottie | Engaging feedback |

### 6.3 Core Data Schema

```
Entities:
┌─────────────────────────────────────────────────────┐
│ HABIT                                                │
├─────────────────────────────────────────────────────┤
│ id: UUID (PK)                                        │
│ name: String                                         │
│ icon: String                                         │
│ colorHex: String                                     │
│ frequencyRaw: String                                 │
│ reminderTime: Date?                                  │
│ createdAt: Date                                      │
│ flexibleStreakWeeks: Int                            │
│ bestStreakWeeks: Int                                │
│ notes: String?                                       │
│ isActive: Bool                                       │
├─────────────────────────────────────────────────────┤
│ Relationship: completions ->> HABITCOMPLETION       │
└─────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────┐
│ HABITCOMPLETION                                      │
├─────────────────────────────────────────────────────┤
│ id: UUID (PK)                                        │
│ completedAt: Date                                    │
│ notes: String?                                       │
├─────────────────────────────────────────────────────┤
│ Relationship: habit -> HABIT                         │
└─────────────────────────────────────────────────────┘
```

### 6.4 Key Algorithm: Flexible Streak Calculator

```swift
import Foundation

final class FlexibleStreakCalculator {
    
    static let defaultThreshold: Double = 0.70
    
    func calculateFlexibleStreak(
        completions: [Date],
        frequency: HabitFrequency,
        threshold: Double = defaultThreshold
    ) -> Int {
        let calendar = Calendar.current
        var streakWeeks = 0
        var currentDate = calendar.startOfDay(for: Date())
        
        while streakWeeks < 520 { // Max 10 years
            let weekRange = self.weekRange(for: currentDate, calendar: calendar)
            let expectedDays = self.expectedDays(for: frequency, in: weekRange, calendar: calendar)
            let completedDays = completions.filter { date in
                expectedDays.contains { calendar.isDate($0, inSameDayAs: date) }
            }
            
            let completionRate = expectedDays.isEmpty ? 0 : Double(completedDays.count) / Double(expectedDays.count)
            
            if completionRate >= threshold {
                streakWeeks += 1
                guard let previousWeek = calendar.date(byAdding: .weekOfYear, value: -1, to: currentDate) else {
                    break
                }
                currentDate = previousWeek
            } else {
                break
            }
        }
        
        return streakWeeks
    }
    
    func weeklyProgress(
        for habit: Habit,
        weekOf date: Date = Date()
    ) -> WeeklyProgress {
        let calendar = Calendar.current
        let weekRange = self.weekRange(for: date, calendar: calendar)
        let expectedDays = self.expectedDays(for: habit.frequency, in: weekRange, calendar: calendar)
        
        var dayStatuses: [WeeklyProgress.DayStatus] = []
        for day in expectedDays {
            let isCompleted = habit.completions.contains { calendar.isDate($0.completedAt, inSameDayAs: day) }
            dayStatuses.append(WeeklyProgress.DayStatus(date: day, isCompleted: isCompleted))
        }
        
        let completionRate = expectedDays.isEmpty ? 0 : Double(dayStatuses.filter { $0.isCompleted }.count) / Double(expectedDays.count)
        
        return WeeklyProgress(
            weekStart: weekRange.lowerBound,
            days: dayStatuses,
            completionRate: completionRate,
            isFlexibleStreakActive: completionRate >= Self.defaultThreshold
        )
    }
    
    private func weekRange(for date: Date, calendar: Calendar) -> Range<Date> {
        let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: date))!
        let endOfWeek = calendar.date(byAdding: .day, value: 7, to: startOfWeek)!
        return startOfWeek..<endOfWeek
    }
    
    private func expectedDays(
        for frequency: HabitFrequency,
        in weekRange: Range<Date>,
        calendar: Calendar
    ) -> [Date] {
        var days: [Date] = []
        var currentDay = weekRange.lowerBound
        
        while currentDay < weekRange.upperBound {
            let weekday = calendar.component(.weekday, from: currentDay)
            
            let shouldInclude: Bool
            switch frequency {
            case .daily:
                shouldInclude = true
            case .weekdays:
                shouldInclude = (2...6).contains(weekday) // Mon-Fri
            case .weekends:
                shouldInclude = weekday == 1 || weekday == 7 // Sun, Sat
            case .custom(let days):
                shouldInclude = days.contains(weekday - 1) // 0-indexed
            case .timesPerWeek:
                shouldInclude = true // Will be handled differently
            }
            
            if shouldInclude {
                days.append(currentDay)
            }
            
            currentDay = calendar.date(byAdding: .day, value: 1, to: currentDay) ?? currentDay
        }
        
        return days
    }
}
```

---

## 7. Implementation Workflow

### 7.1 Development Phases

#### Phase 1: Foundation (Week 1)

```
Day 1-2: Project Setup
├── Create Xcode project with SwiftUI
├── Configure Core Data model
├── Set up project structure (folders, groups)
├── Add basic app icons and launch screen
└── Configure Git repository

Day 3-4: Data Layer
├── Implement Core Data stack
├── Create Habit and HabitCompletion entities
├── Build DataService for CRUD operations
├── Write unit tests for data layer
└── Implement FlexibleStreakCalculator

Day 5-7: Core UI
├── Build TodayView with progress ring
├── Create HabitCard component
├── Implement habit completion flow
├── Add basic animations
└── Create tab navigation
```

#### Phase 2: Core Features (Week 2)

```
Day 8-10: Habit Management
├── Build HabitFormView (create/edit)
├── Implement HabitDetailView
├── Add habit deletion with confirmation
├── Create habit templates
└── Implement icon/color selection

Day 11-14: Notifications & Reminders
├── Set up UserNotifications framework
├── Create notification scheduling logic
├── Build reminder configuration UI
├── Implement notification actions
└── Test notification delivery
```

#### Phase 3: Enhancement (Week 3)

```
Day 15-17: Statistics & Progress
├── Build StatisticsView with charts
├── Implement weekly/monthly views
├── Create calendar heat map
├── Add streak milestone celebrations
└── Build progress sharing (optional)

Day 18-21: Polish & Testing
├── UI refinement and animations
├── Accessibility audit
├── Performance optimization
├── Bug fixes and edge cases
└── Beta testing preparation
```

#### Phase 4: Advanced Features (Weeks 4-5)

```
Week 4: Integrations
├── HealthKit integration
├── iCloud sync with CloudKit
├── Home screen widgets
└── Apple Watch companion app

Week 5: Launch Preparation
├── App Store assets (screenshots, previews)
├── Privacy policy and support URL
├── App Store Connect configuration
├── TestFlight beta testing
└── App Store submission
```

### 7.2 Git Workflow

```
Branch Strategy:
├── main              // Production-ready code
├── develop           // Integration branch
├── feature/*         // Feature branches
├── bugfix/*          // Bug fix branches
└── release/*         // Release preparation

Commit Message Format:
<type>(<scope>): <subject>

Types:
- feat: New feature
- fix: Bug fix
- refactor: Code refactoring
- style: UI/styling changes
- test: Adding tests
- docs: Documentation
- chore: Maintenance

Examples:
- feat(today): add progress ring animation
- fix(streak): correct weekly calculation
- refactor(data): extract Core Data stack
```

---

## 8. Code Generation Rules

### 8.1 Module Organization Principles

**Rule 1: Single Responsibility**
```
Each file/module should have ONE reason to change.

✅ CORRECT:
- TodayViewModel.swift → Manages today view state only
- NotificationService.swift → Handles notifications only
- FlexibleStreakCalculator.swift → Calculates streaks only

❌ INCORRECT:
- HabitManager.swift → Manages habits, notifications, sync, AND UI
```

**Rule 2: High Cohesion, Low Coupling**
```
Related code should be together; unrelated code should be separate.

✅ CORRECT:
Views/Habit/
├── HabitDetailView.swift
├── HabitFormView.swift
└── HabitCard.swift

Services/
├── DataService.swift
├── NotificationService.swift
└── HealthKitService.swift

❌ INCORRECT:
HabitDetailViewAndServiceAndViewModel.swift
```

**Rule 3: Semantic File Naming**
```
File names should clearly indicate their purpose.

Pattern: <Entity><Type>.swift

Examples:
- Habit.swift (Model)
- HabitViewModel.swift (ViewModel)
- HabitDetailView.swift (View)
- HabitDataService.swift (Service)
- Habit+Extensions.swift (Extension)
```

### 8.2 Code Reuse Principles

**Rule 4: Three-Strike Rule**
```
Before abstracting, wait for THREE instances of similar code.

Instance 1: Write specific code
Instance 2: Copy with modifications
Instance 3: NOW abstract into reusable component

Example:
// First occurrence - specific
func formatTodayDate() -> String {
    let formatter = DateFormatter()
    formatter.dateStyle = .medium
    return formatter.string(from: Date())
}

// Second occurrence - similar pattern
func formatWeekDate() -> String {
    let formatter = DateFormatter()
    formatter.dateStyle = .medium
    return formatter.string(from: weekStart)
}

// Third occurrence - ABSTRACT
extension Date {
    func formatted(style: DateFormatter.Style = .medium) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = style
        return formatter.string(from: self)
    }
}
```

**Rule 5: Prefer Composition Over Inheritance**
```
✅ CORRECT (Composition):
struct HabitCard: View {
    let habit: Habit
    let progressRing: ProgressRing
    let streakBadge: StreakBadge
}

❌ INCORRECT (Deep Inheritance):
BaseView → CardView → ProgressCardView → HabitCardView
```

### 8.3 Code Cleanup Rules

**Rule 6: Mark Deprecated Before Deletion**
```
When replacing code:

Step 1: Mark as deprecated
@available(*, deprecated, message: "Use calculateFlexibleStreak() instead")
func calculateStreak() -> Int { ... }

Step 2: Verify no usage
- Search codebase for calls
- Run tests
- Check for warnings

Step 3: Remove after verification
// Delete deprecated code
// Update commit message: "refactor: remove deprecated calculateStreak()"
```

**Rule 7: Clean Up Unused Code**
```
When removing features:

1. Remove code references
2. Remove associated tests
3. Remove assets (images, strings)
4. Update documentation
5. Commit with clear message:
   "refactor(habit): remove unused streak reset feature"
```

### 8.4 Native iOS Priority

**Rule 8: Use Apple Native Solutions First**
```
Priority Order:
1. iOS SDK native frameworks
2. Swift standard library
3. Apple sample code patterns
4. Well-maintained Apple frameworks
5. Third-party libraries (last resort)

Examples:
✅ Use Swift Charts (iOS 16+) instead of DGCharts
✅ Use Core Data instead of Realm
✅ Use CloudKit instead of Firebase
✅ Use SwiftUI animations instead of Lottie (when possible)
```

**Rule 9: Convert Non-Native Code to Swift/SwiftUI**
```
When referencing GitHub projects:

Original (Kotlin/Flutter):
class HabitCalculator {
    fun calculateScore(completions: List<LocalDate>): Double {
        // Kotlin implementation
    }
}

Convert to Swift:
struct HabitCalculator {
    func calculateScore(completions: [Date]) -> Double {
        // Swift implementation with native types
    }
}

Key Conversions:
- List<T> → [T] (Array)
- LocalDate → Date
- Flow → Combine Publisher
- Compose → SwiftUI
- Room → Core Data
```

---

## 9. Testing & Acceptance Criteria

### 9.1 Unit Testing Requirements

```swift
// Test Coverage Minimum: 80%

// MARK: - FlexibleStreakCalculator Tests
final class FlexibleStreakCalculatorTests: XCTestCase {
    
    var calculator: FlexibleStreakCalculator!
    
    override func setUp() {
        calculator = FlexibleStreakCalculator()
    }
    
    // Test: Perfect week = 1 streak
    func testPerfectWeekReturnsOneStreak() {
        let completions = (0..<7).map { dayOffset in
            Calendar.current.date(byAdding: .day, value: -dayOffset, to: Date())!
        }
        let streak = calculator.calculateFlexibleStreak(completions: completions, frequency: .daily)
        XCTAssertEqual(streak, 1)
    }
    
    // Test: 70% completion = streak continues
    func testSeventyPercentKeepsStreak() {
        // 5 out of 7 days = 71%
        let completions = (0..<5).map { dayOffset in
            Calendar.current.date(byAdding: .day, value: -dayOffset, to: Date())!
        }
        let streak = calculator.calculateFlexibleStreak(completions: completions, frequency: .daily)
        XCTAssertEqual(streak, 1)
    }
    
    // Test: Below 70% = streak breaks
    func testBelowSeventyPercentBreaksStreak() {
        // 4 out of 7 days = 57%
        let completions = (0..<4).map { dayOffset in
            Calendar.current.date(byAdding: .day, value: -dayOffset, to: Date())!
        }
        let streak = calculator.calculateFlexibleStreak(completions: completions, frequency: .daily)
        XCTAssertEqual(streak, 0)
    }
    
    // Test: Multiple weeks streak
    func testMultipleWeekStreak() {
        var completions: [Date] = []
        for week in 0..<3 {
            for day in 0..<5 { // 5 days per week
                let date = Calendar.current.date(byAdding: .day, value: -(week * 7 + day), to: Date())!
                completions.append(date)
            }
        }
        let streak = calculator.calculateFlexibleStreak(completions: completions, frequency: .daily)
        XCTAssertEqual(streak, 3)
    }
}
```

### 9.2 UI Testing Requirements

```swift
final class FlexStreakUITests: XCTestCase {
    
    var app: XCUIApplication!
    
    override func setUp() {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }
    
    // Test: Create new habit
    func testCreateNewHabit() {
        // Tap add button
        app.buttons["add_habit"].tap()
        
        // Enter habit name
        let nameField = app.textFields["habit_name"]
        nameField.tap()
        nameField.typeText("Morning Run")
        
        // Save
        app.buttons["save_habit"].tap()
        
        // Verify habit appears
        XCTAssertTrue(app.staticTexts["Morning Run"].exists)
    }
    
    // Test: Complete habit
    func testCompleteHabit() {
        // Find first habit card
        let firstHabit = app.buttons["habit_card_0"]
        XCTAssertTrue(firstHabit.exists)
        
        // Tap to complete
        firstHabit.tap()
        
        // Verify completion state
        XCTAssertTrue(app.images["checkmark"].exists)
    }
    
    // Test: View weekly progress
    func testViewWeeklyProgress() {
        // Navigate to progress tab
        app.tabBars.buttons["Progress"].tap()
        
        // Verify chart exists
        XCTAssertTrue(app.otherElements["weekly_chart"].exists)
    }
}
```

### 9.3 Acceptance Criteria Checklist

#### Functional Requirements

| ID | Criteria | Priority | Status |
|----|----------|----------|--------|
| F1 | User can create a new habit with name, icon, color | P0 | ☐ |
| F2 | User can edit existing habit details | P0 | ☐ |
| F3 | User can delete habit with confirmation | P0 | ☐ |
| F4 | User can mark habit as complete for today | P0 | ☐ |
| F5 | Flexible streak calculates correctly (70% threshold) | P0 | ☐ |
| F6 | User can set reminder time for habit | P0 | ☐ |
| F7 | Notifications are delivered at scheduled time | P0 | ☐ |
| F8 | Weekly progress view shows completion rate | P1 | ☐ |
| F9 | User can view habit history | P1 | ☐ |
| F10 | Data persists between app launches | P0 | ☐ |
| F11 | iCloud sync works across devices | P1 | ☐ |
| F12 | HealthKit integration for health habits | P1 | ☐ |
| F13 | Home screen widget shows today's habits | P2 | ☐ |
| F14 | Apple Watch app for quick completion | P2 | ☐ |

#### Non-Functional Requirements

| ID | Criteria | Target | Status |
|----|----------|--------|--------|
| NF1 | App launch time | < 2 seconds | ☐ |
| NF2 | Habit completion response | < 100ms | ☐ |
| NF3 | Memory usage | < 100MB | ☐ |
| NF4 | Battery impact | Minimal | ☐ |
| NF5 | Accessibility score | 100% VoiceOver | ☐ |
| NF6 | Crash-free rate | > 99.5% | ☐ |
| NF7 | Test coverage | > 80% | ☐ |

#### UI/UX Requirements

| ID | Criteria | Status |
|----|----------|--------|
| UI1 | Follows Apple Human Interface Guidelines | ☐ |
| UI2 | Supports Dynamic Type (AX sizes) | ☐ |
| UI3 | Works in both Light and Dark mode | ☐ |
| UI4 | Supports Reduce Motion accessibility | ☐ |
| UI5 | All interactive elements have 44pt minimum tap target | ☐ |
| UI6 | Color contrast meets WCAG AA | ☐ |
| UI7 | Animations are smooth (60fps) | ☐ |

### 9.4 Test Scenarios

```
Scenario 1: New User Onboarding
Given: App is freshly installed
When: User opens app for first time
Then: Show welcome screen with habit templates
And: Allow user to create first habit
And: Show celebration on first completion

Scenario 2: Flexible Streak Preservation
Given: User has 3-week streak
When: User misses 2 days in current week
Then: Streak continues (5/7 = 71% > 70%)
And: Show encouraging message

Scenario 3: Streak Break (Below Threshold)
Given: User has 2-week streak
When: User only completes 4 days this week (57%)
Then: Streak resets to 0
And: Show supportive message, not punitive

Scenario 4: HealthKit Auto-Completion
Given: User has "Walk 10000 steps" habit
When: HealthKit records 10000+ steps
Then: Habit automatically marked complete
And: Show notification of auto-completion

Scenario 5: Cross-Device Sync
Given: User has iCloud enabled
When: User completes habit on iPhone
Then: Completion syncs to iPad and Apple Watch
And: All devices show updated streak
```

---

## 10. Apple App Store Compliance

### 10.1 App Store Guidelines Checklist

#### Safety (Section 1)

| Guideline | Requirement | Compliance |
|-----------|-------------|------------|
| 1.1 | No objectionable content | ✅ N/A |
| 1.2 | UGC moderation (if applicable) | ✅ No UGC |
| 1.3 | Kids category requirements | ✅ Not targeting kids |
| 1.4 | No physical harm risk | ✅ N/A |
| 1.5 | Developer contact info | ☐ Add to settings |
| 1.6 | Data security measures | ☐ Implement encryption |
| 1.7 | Criminal activity reporting | ✅ N/A |

#### Performance (Section 2)

| Guideline | Requirement | Compliance |
|-----------|-------------|------------|
| 2.1 | Complete, bug-free app | ☐ Test thoroughly |
| 2.2 | No beta/test versions | ✅ Production only |
| 2.3 | Accurate metadata | ☐ Prepare screenshots |
| 2.4 | Hardware compatibility | ☐ Test on multiple devices |
| 2.5 | Software requirements | ✅ iOS 16+ clearly stated |

#### Business (Section 3)

| Guideline | Requirement | Compliance |
|-----------|-------------|------------|
| 3.1 | In-app purchase for digital goods | ☐ Configure IAP |
| 3.2 | Subscription requirements | ☐ If offering subscription |
| 3.3 | No spam/misleading ads | ✅ No ads in free tier |
| 3.4 | App Store rating | ☐ Request rating |

#### Design (Section 4)

| Guideline | Requirement | Compliance |
|-----------|-------------|------------|
| 4.1 | Follow HIG | ☐ Design review |
| 4.2 | No minimum functionality | ✅ Full features |
| 4.3 | No copycat design | ✅ Original design |

#### Legal (Section 5)

| Guideline | Requirement | Compliance |
|-----------|-------------|------------|
| 5.1 | Privacy policy | ☐ Create privacy policy |
| 5.2 | Data collection disclosure | ☐ App Privacy details |
| 5.3 | No intellectual property infringement | ✅ Original content |

### 10.2 Required App Store Assets

```
App Store Connect Requirements:

1. App Icon
   - 1024x1024px PNG
   - No alpha channel
   - No rounded corners (system adds)

2. Screenshots (Required)
   - iPhone 6.7" (iPhone 14 Pro Max): 1290x2796px
   - iPhone 6.5" (iPhone 11 Pro Max): 1242x2688px
   - iPhone 5.5" (iPhone 8 Plus): 1242x2208px
   - iPad Pro 12.9": 2048x2732px

3. App Preview Videos (Optional but Recommended)
   - 15-30 seconds
   - Show core functionality
   - MP4 format

4. Metadata
   - App Name: "FlexStreak" (max 30 chars)
   - Subtitle: "Flexible Habit Tracker" (max 30 chars)
   - Description: 4000 chars max
   - Keywords: "habit,tracker,ADHD,streak,productivity,goals"
   - Category: Health & Fitness
   - Age Rating: 4+

5. URLs
   - Privacy Policy URL: Required
   - Support URL: Required
   - Marketing URL: Optional
```

### 10.3 Privacy Requirements

```swift
// Info.plist Privacy Descriptions

<key>NSHealthShareUsageDescription</key>
<string>FlexStreak reads your health data to automatically mark habits as complete when you reach your goals.</string>

<key>NSHealthUpdateUsageDescription</key>
<string>FlexStreak can write to HealthKit to track your habit completions.</string>

<key>NSUserNotificationsUsageDescription</key>
<string>FlexStreak sends reminders to help you stay on track with your habits.</string>

<key>NSFaceIDUsageDescription</key>
<string>Face ID is used to protect your habit data with biometric authentication.</string>
```

### 10.4 In-App Purchase Configuration

```
Pro Tier Subscription:

Product ID: com.flexstreak.pro.monthly
Type: Auto-renewable subscription
Price: $2.99/month (Tier 3)

Pro Features:
- Unlimited habits (Free: 5 habits)
- Advanced statistics
- Custom themes
- Priority support
- Apple Watch complications
- Widget customization

Product ID: com.flexstreak.pro.yearly
Type: Auto-renewable subscription
Price: $19.99/year (Tier 20)
Value: Save 44% vs monthly
```

---

## 11. Development Timeline

### 11.1 Sprint Plan

```
SPRINT 1: Foundation (Week 1)
├── Day 1-2: Project setup, Core Data model
├── Day 3-4: DataService implementation
├── Day 5-6: FlexibleStreakCalculator
└── Day 7: TodayView basic UI

SPRINT 2: Core Features (Week 2)
├── Day 8-9: Habit CRUD operations
├── Day 10-11: HabitFormView, HabitDetailView
├── Day 12-13: Notification system
└── Day 14: Testing & bug fixes

SPRINT 3: Polish (Week 3)
├── Day 15-16: StatisticsView with charts
├── Day 17-18: Animations & celebrations
├── Day 19-20: Accessibility audit
└── Day 21: Performance optimization

SPRINT 4: Integration (Week 4)
├── Day 22-23: HealthKit integration
├── Day 24-25: iCloud sync
├── Day 26-27: Widget development
└── Day 28: Apple Watch app

SPRINT 5: Launch (Week 5)
├── Day 29-30: App Store assets
├── Day 31-32: Beta testing
├── Day 33-34: Bug fixes from beta
└── Day 35: App Store submission
```

### 11.2 Milestone Deliverables

| Milestone | Date | Deliverable |
|-----------|------|-------------|
| M1 | Week 1 End | Working prototype with data persistence |
| M2 | Week 2 End | Full CRUD + notifications |
| M3 | Week 3 End | Polished UI, animations, accessibility |
| M4 | Week 4 End | All integrations complete |
| M5 | Week 5 End | App Store submission ready |

### 11.3 Risk Mitigation

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|------------|
| HealthKit rejection | Medium | High | Test with multiple data types |
| iCloud sync issues | Medium | Medium | Implement conflict resolution |
| Notification delivery | Low | Medium | Test on multiple devices |
| App Store review delay | Low | High | Submit early, respond quickly |

---

## Appendix A: Habit Templates

```json
[
  {
    "name": "Morning Walk",
    "icon": "figure.walk",
    "category": "fitness",
    "frequency": "daily",
    "suggestedTime": "07:00"
  },
  {
    "name": "Drink 8 Glasses of Water",
    "icon": "drop.fill",
    "category": "health",
    "frequency": "daily",
    "suggestedTime": null
  },
  {
    "name": "Read 20 Minutes",
    "icon": "book.fill",
    "category": "learning",
    "frequency": "daily",
    "suggestedTime": "21:00"
  },
  {
    "name": "Meditate",
    "icon": "brain.head.profile",
    "category": "mindfulness",
    "frequency": "daily",
    "suggestedTime": "06:30"
  },
  {
    "name": "Exercise 3x per Week",
    "icon": "dumbbell.fill",
    "category": "fitness",
    "frequency": "timesPerWeek",
    "frequencyValue": 3,
    "suggestedTime": "18:00"
  },
  {
    "name": "No Social Media Before Noon",
    "icon": "app.badge.checkmark",
    "category": "productivity",
    "frequency": "weekdays",
    "suggestedTime": null
  }
]
```

---

## Appendix B: Motivational Messages

```swift
enum MotivationalMessage {
    static let completions = [
        "Great job! 🎉",
        "You're crushing it! 💪",
        "Another step forward! 🚀",
        "Keep that momentum! ⭐",
        "You showed up today! 🌟",
        "Progress is progress! 📈",
        "One day at a time! 🌅"
    ]
    
    static let streakMilestones: [Int: String] = [
        1: "First week complete! 🏆",
        4: "One month strong! 🎯",
        12: "Quarter of excellence! 🥇",
        24: "Half a year of progress! 💎",
        52: "One year achievement! 🏅"
    ]
    
    static let encouragement = [
        "Every completion counts!",
        "Progress over perfection!",
        "You're doing better than you think!",
        "Small steps lead to big changes!",
        "Your future self thanks you!"
    ]
}
```

---

## Appendix C: Error Messages

```swift
enum ErrorMessage: String, LocalizedError {
    case habitNotFound = "Habit not found. It may have been deleted."
    case dataSaveFailed = "Failed to save changes. Please try again."
    case notificationDenied = "Notifications are disabled. Enable in Settings."
    case healthKitNotAvailable = "HealthKit is not available on this device."
    case healthKitNotAuthorized = "HealthKit access was denied. Enable in Settings."
    case iCloudNotAvailable = "iCloud sync is not available. Check your iCloud settings."
    case syncConflict = "Sync conflict detected. Your local data has been preserved."
    
    var errorDescription: String? {
        return self.rawValue
    }
}
```

---

**Document End**

*This guide should be followed strictly during development. All code must conform to the rules specified in Section 8. Any deviations should be documented and approved before implementation.*
