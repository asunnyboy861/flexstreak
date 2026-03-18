import WidgetKit
import SwiftUI

struct FlexStreakWidgetEntry: TimelineEntry {
    let date: Date
    let progress: Double
    let completedCount: Int
    let totalCount: Int
    let topHabit: String
}

struct FlexStreakWidgetProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> FlexStreakWidgetEntry {
        FlexStreakWidgetEntry(date: Date(), progress: 0.75, completedCount: 3, totalCount: 4, topHabit: "Morning Walk")
    }

    func snapshot(for configuration: ConfigurationAppIntent, in context: Context) async -> FlexStreakWidgetEntry {
        let data = readWidgetData()
        return FlexStreakWidgetEntry(
            date: Date(),
            progress: data.progress,
            completedCount: data.completedCount,
            totalCount: data.totalCount,
            topHabit: data.topHabit
        )
    }
    
    func timeline(for configuration: ConfigurationAppIntent, in context: Context) async -> Timeline<FlexStreakWidgetEntry> {
        let data = readWidgetData()
        
        let entry = FlexStreakWidgetEntry(
            date: Date(),
            progress: data.progress,
            completedCount: data.completedCount,
            totalCount: data.totalCount,
            topHabit: data.topHabit
        )
        
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 30, to: Date())!
        return Timeline(entries: [entry], policy: .after(nextUpdate))
    }
    
    private func readWidgetData() -> (progress: Double, completedCount: Int, totalCount: Int, topHabit: String) {
        let sharedDefaults = UserDefaults(suiteName: "group.com.flexstreak.app")
        
        let progress = sharedDefaults?.double(forKey: "widget_progress") ?? 0
        let completedCount = sharedDefaults?.integer(forKey: "widget_completedCount") ?? 0
        let totalCount = sharedDefaults?.integer(forKey: "widget_totalCount") ?? 0
        let topHabit = sharedDefaults?.string(forKey: "widget_topHabit") ?? ""
        
        return (progress, completedCount, totalCount, topHabit)
    }
}

struct FlexStreakWidgetView: View {
    let entry: FlexStreakWidgetEntry
    @Environment(\.widgetFamily) var family
    
    var body: some View {
        switch family {
        case .systemSmall:
            SmallWidgetView(entry: entry)
        case .systemMedium:
            MediumWidgetView(entry: entry)
        case .systemLarge:
            LargeWidgetView(entry: entry)
        default:
            SmallWidgetView(entry: entry)
        }
    }
}

struct SmallWidgetView: View {
    let entry: FlexStreakWidgetEntry
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 8)
                
                Circle()
                    .trim(from: 0, to: entry.progress)
                    .stroke(Color(hex: "6366F1"), style: StrokeStyle(lineWidth: 8, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                
                VStack(spacing: 2) {
                    Text("\(Int(entry.progress * 100))%")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)
                    
                    Text("Today")
                        .font(.system(size: 10, weight: .medium, design: .rounded))
                        .foregroundColor(.secondary)
                }
            }
            .frame(width: 70, height: 70)
            
            Text("\(entry.completedCount)/\(entry.totalCount)")
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundColor(.primary)
        }
        .containerBackground(.fill.tertiary, for: .widget)
    }
}

struct MediumWidgetView: View {
    let entry: FlexStreakWidgetEntry
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 10)
                
                Circle()
                    .trim(from: 0, to: entry.progress)
                    .stroke(
                        LinearGradient(
                            colors: [Color(hex: "6366F1"), Color(hex: "8B5CF6")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        style: StrokeStyle(lineWidth: 10, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                
                VStack(spacing: 2) {
                    Text("\(Int(entry.progress * 100))%")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)
                }
            }
            .frame(width: 80, height: 80)
            
            VStack(alignment: .leading, spacing: 6) {
                Text("Today's Progress")
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundColor(.primary)
                
                Text("\(entry.completedCount) of \(entry.totalCount) habits done")
                    .font(.system(size: 13, design: .rounded))
                    .foregroundColor(.secondary)
                
                if !entry.topHabit.isEmpty {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 10))
                            .foregroundColor(.orange)
                        
                        Text(entry.topHabit)
                            .font(.system(size: 12, design: .rounded))
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }
                }
            }
            
            Spacer()
        }
        .padding()
        .containerBackground(.fill.tertiary, for: .widget)
    }
}

struct LargeWidgetView: View {
    let entry: FlexStreakWidgetEntry
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("FlexStreak")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)
                
                Spacer()
                
                Text(entry.date.formatted(date: .abbreviated, time: .omitted))
                    .font(.system(size: 12, design: .rounded))
                    .foregroundColor(.secondary)
            }
            
            HStack(spacing: 20) {
                ZStack {
                    Circle()
                        .stroke(Color.gray.opacity(0.2), lineWidth: 12)
                    
                    Circle()
                        .trim(from: 0, to: entry.progress)
                        .stroke(
                            LinearGradient(
                                colors: [Color(hex: "6366F1"), Color(hex: "8B5CF6"), Color(hex: "10B981")],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            style: StrokeStyle(lineWidth: 12, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                    
                    VStack(spacing: 2) {
                        Text("\(Int(entry.progress * 100))%")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(.primary)
                        
                        Text("Complete")
                            .font(.system(size: 11, design: .rounded))
                            .foregroundColor(.secondary)
                    }
                }
                .frame(width: 100, height: 100)
                
                VStack(alignment: .leading, spacing: 8) {
                    StatRow(label: "Done", value: "\(entry.completedCount)", color: Color(hex: "10B981"))
                    StatRow(label: "Remaining", value: "\(entry.totalCount - entry.completedCount)", color: Color(hex: "F59E0B"))
                    StatRow(label: "Total", value: "\(entry.totalCount)", color: Color(hex: "6366F1"))
                }
                
                Spacer()
            }
            
            Divider()
            
            HStack {
                Image(systemName: "star.fill")
                    .foregroundColor(.orange)
                    .font(.system(size: 12))
                
                Text("Next: \(entry.topHabit.isEmpty ? "All done!" : entry.topHabit)")
                    .font(.system(size: 14, design: .rounded))
                    .foregroundColor(.secondary)
                
                Spacer()
            }
        }
        .padding()
        .containerBackground(.fill.tertiary, for: .widget)
    }
}

struct StatRow: View {
    let label: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 8) {
            Circle()
                .fill(color)
                .frame(width: 8, height: 8)
            
            Text(label)
                .font(.system(size: 13, design: .rounded))
                .foregroundColor(.secondary)
            
            Spacer()
            
            Text(value)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundColor(.primary)
        }
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

struct FlexStreakWidget: Widget {
    let kind: String = "FlexStreakWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: ConfigurationAppIntent.self, provider: FlexStreakWidgetProvider()) { entry in
            FlexStreakWidgetView(entry: entry)
        }
        .configurationDisplayName("Today's Progress")
        .description("Track your daily habit progress at a glance.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}

#Preview(as: .systemSmall) {
    FlexStreakWidget()
} timeline: {
    FlexStreakWidgetEntry(date: .now, progress: 0.75, completedCount: 3, totalCount: 4, topHabit: "Morning Walk")
    FlexStreakWidgetEntry(date: .now, progress: 0.5, completedCount: 2, totalCount: 4, topHabit: "Drink Water")
}
