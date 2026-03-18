import Foundation

enum DataExportError: LocalizedError {
    case noDataToExport
    case encodingFailed
    case fileWriteFailed
    
    var errorDescription: String? {
        switch self {
        case .noDataToExport:
            return "No data available to export"
        case .encodingFailed:
            return "Failed to encode data"
        case .fileWriteFailed:
            return "Failed to write file"
        }
    }
}

struct ExportData: Codable {
    let exportDate: Date
    let appVersion: String
    let habits: [Habit]
    let completions: [HabitCompletion]
    let statistics: ExportStatistics
}

struct ExportStatistics: Codable {
    let totalHabits: Int
    let activeHabits: Int
    let totalCompletions: Int
    let totalStreakWeeks: Int
    let averageCompletionRate: Double
}

final class DataExportService {
    static let shared = DataExportService()
    
    private init() {}
    
    func exportToJSON() throws -> URL {
        let dataService = DataService.shared
        
        guard !dataService.habits.isEmpty else {
            throw DataExportError.noDataToExport
        }
        
        let statistics = calculateStatistics()
        
        let exportData = ExportData(
            exportDate: Date(),
            appVersion: "1.1.0",
            habits: dataService.habits,
            completions: dataService.completions,
            statistics: statistics
        )
        
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601
        
        guard let jsonData = try? encoder.encode(exportData) else {
            throw DataExportError.encodingFailed
        }
        
        let fileName = "FlexStreak_Export_\(Date().formattedExport).json"
        let tempDir = FileManager.default.temporaryDirectory
        let fileURL = tempDir.appendingPathComponent(fileName)
        
        do {
            try jsonData.write(to: fileURL)
            return fileURL
        } catch {
            throw DataExportError.fileWriteFailed
        }
    }
    
    func exportToCSV() throws -> URL {
        let dataService = DataService.shared
        
        guard !dataService.habits.isEmpty else {
            throw DataExportError.noDataToExport
        }
        
        var csvContent = "Habit Name,Icon,Color,Frequency,Times Per Week,Is Active,Reminder Enabled,Reminder Time,Created At\n"
        
        for habit in dataService.habits {
            let row = [
                habit.name.csvEscaped,
                habit.icon,
                habit.colorHex,
                habit.frequency.displayName,
                "\(habit.timesPerWeek)",
                habit.isActive ? "Yes" : "No",
                habit.reminderEnabled ? "Yes" : "No",
                habit.reminderTime?.formattedTime ?? "",
                habit.createdAt.formattedExport
            ].joined(separator: ",")
            
            csvContent += row + "\n"
        }
        
        csvContent += "\n\nCompletions\n"
        csvContent += "Habit ID,Completed At\n"
        
        for completion in dataService.completions {
            let row = [
                completion.habitId.uuidString,
                completion.completedAt.formattedExport
            ].joined(separator: ",")
            
            csvContent += row + "\n"
        }
        
        let fileName = "FlexStreak_Export_\(Date().formattedExport).csv"
        let tempDir = FileManager.default.temporaryDirectory
        let fileURL = tempDir.appendingPathComponent(fileName)
        
        do {
            try csvContent.write(to: fileURL, atomically: true, encoding: .utf8)
            return fileURL
        } catch {
            throw DataExportError.fileWriteFailed
        }
    }
    
    func importFromJSON(from url: URL) throws -> ImportResult {
        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        let importData = try decoder.decode(ExportData.self, from: data)
        
        let dataService = DataService.shared
        
        var newHabits = 0
        var updatedHabits = 0
        var newCompletions = 0
        
        for habit in importData.habits {
            if dataService.habits.contains(where: { $0.id == habit.id }) {
                dataService.updateHabit(habit)
                updatedHabits += 1
            } else {
                dataService.addHabit(habit)
                newHabits += 1
            }
        }
        
        for completion in importData.completions {
            if !dataService.completions.contains(where: { $0.id == completion.id }) {
                dataService.completions.append(completion)
                newCompletions += 1
            }
        }
        
        dataService.saveData()
        
        return ImportResult(
            habitsImported: newHabits,
            habitsUpdated: updatedHabits,
            completionsImported: newCompletions,
            sourceDate: importData.exportDate
        )
    }
    
    private func calculateStatistics() -> ExportStatistics {
        let dataService = DataService.shared
        let activeHabits = dataService.activeHabits()
        
        let totalStreakWeeks = activeHabits.reduce(0) { total, habit in
            let completions = dataService.completions(for: habit)
            return total + FlexibleStreakCalculator.shared.calculateFlexibleStreak(
                habit: habit,
                completions: completions
            )
        }
        
        let totalExpectedDays = activeHabits.reduce(0) { total, habit in
            let weekRange = FlexibleStreakCalculator.shared.weekRange(for: Date())
            return total + habit.frequency.expectedDays(
                in: weekRange,
                calendar: .current,
                timesPerWeek: habit.timesPerWeek
            ).count
        }
        
        let completionRate = totalExpectedDays > 0
            ? Double(dataService.completedTodayCount()) / Double(activeHabits.count)
            : 0
        
        return ExportStatistics(
            totalHabits: dataService.habits.count,
            activeHabits: activeHabits.count,
            totalCompletions: dataService.completions.count,
            totalStreakWeeks: totalStreakWeeks,
            averageCompletionRate: completionRate
        )
    }
}

struct ImportResult {
    let habitsImported: Int
    let habitsUpdated: Int
    let completionsImported: Int
    let sourceDate: Date
    
    var summary: String {
        var parts: [String] = []
        
        if habitsImported > 0 {
            parts.append("\(habitsImported) habits imported")
        }
        if habitsUpdated > 0 {
            parts.append("\(habitsUpdated) habits updated")
        }
        if completionsImported > 0 {
            parts.append("\(completionsImported) completions imported")
        }
        
        return parts.isEmpty ? "No changes made" : parts.joined(separator: ", ")
    }
}

private extension String {
    var csvEscaped: String {
        if self.contains(",") || self.contains("\"") || self.contains("\n") {
            return "\"" + self.replacingOccurrences(of: "\"", with: "\"\"") + "\""
        }
        return self
    }
}

private extension Date {
    var formattedExport: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd_HH-mm-ss"
        return formatter.string(from: self)
    }
}
