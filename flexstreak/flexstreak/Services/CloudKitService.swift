import Foundation
import CloudKit

final class CloudKitService: ObservableObject {
    static let shared = CloudKitService()
    
    private let container: CKContainer
    private let database: CKDatabase
    
    private let habitRecordType = "Habit"
    private let completionRecordType = "HabitCompletion"
    
    @Published var isSyncing = false
    @Published var lastSyncDate: Date?
    @Published var syncError: String?
    @Published var iCloudAvailable = false
    
    private init() {
        container = CKContainer(identifier: "iCloud.com.zzoutuo.flexstreak")
        database = container.privateCloudDatabase
        checkiCloudStatus()
    }
    
    func checkiCloudStatus() {
        container.accountStatus { [weak self] status, _ in
            DispatchQueue.main.async {
                self?.iCloudAvailable = status == .available
            }
        }
    }
    
    func fetchAllHabits(completion: @escaping ([Habit]?, Error?) -> Void) {
        let query = CKQuery(recordType: habitRecordType, predicate: NSPredicate(value: true))
        query.sortDescriptors = [NSSortDescriptor(key: "createdAt", ascending: false)]
        
        database.perform(query, inZoneWith: nil) { records, error in
            if let error = error {
                completion(nil, error)
                return
            }
            
            guard let records = records else {
                completion([], nil)
                return
            }
            
            let habits = records.compactMap { self.habitFromRecord($0) }
            completion(habits, nil)
        }
    }
    
    func saveHabit(_ habit: Habit, completion: @escaping (Bool, Error?) -> Void) {
        let record = recordFromHabit(habit)
        
        database.save(record) { _, error in
            DispatchQueue.main.async {
                completion(error == nil, error)
            }
        }
    }
    
    func updateHabit(_ habit: Habit, completion: @escaping (Bool, Error?) -> Void) {
        let recordID = CKRecord.ID(recordName: habit.id.uuidString)
        
        database.fetch(withRecordID: recordID) { [weak self] record, error in
            guard let record = record, error == nil else {
                completion(false, error)
                return
            }
            
            self?.updateRecord(record, with: habit)
            
            self?.database.save(record) { _, saveError in
                DispatchQueue.main.async {
                    completion(saveError == nil, saveError)
                }
            }
        }
    }
    
    func deleteHabit(_ habit: Habit, completion: @escaping (Bool, Error?) -> Void) {
        let recordID = CKRecord.ID(recordName: habit.id.uuidString)
        
        database.delete(withRecordID: recordID) { _, error in
            DispatchQueue.main.async {
                completion(error == nil, error)
            }
        }
    }
    
    func saveCompletion(_ completion: HabitCompletion, habitId: UUID, complete: @escaping (Bool, Error?) -> Void) {
        let record = CKRecord(recordType: completionRecordType, recordID: CKRecord.ID(recordName: completion.id.uuidString))
        record["habitId"] = habitId.uuidString
        record["completedAt"] = completion.completedAt
        
        database.save(record) { _, error in
            DispatchQueue.main.async {
                complete(error == nil, error)
            }
        }
    }
    
    func deleteCompletion(_ completion: HabitCompletion, complete: @escaping (Bool, Error?) -> Void) {
        let recordID = CKRecord.ID(recordName: completion.id.uuidString)
        
        database.delete(withRecordID: recordID) { _, error in
            DispatchQueue.main.async {
                complete(error == nil, error)
            }
        }
    }
    
    func syncAllData(habits: [Habit], completions: [HabitCompletion], progress: @escaping (Double) -> Void, completion: @escaping (Bool) -> Void) {
        DispatchQueue.main.async {
            self.isSyncing = true
            self.syncError = nil
        }
        
        let total = habits.count + completions.count
        var completed = 0
        
        let group = DispatchGroup()
        
        for habit in habits {
            group.enter()
            saveHabit(habit) { _, _ in
                completed += 1
                progress(Double(completed) / Double(total))
                group.leave()
            }
        }
        
        for completion in completions {
            group.enter()
            saveCompletion(completion, habitId: completion.habitId) { _, _ in
                completed += 1
                progress(Double(completed) / Double(total))
                group.leave()
            }
        }
        
        group.notify(queue: .main) {
            self.isSyncing = false
            self.lastSyncDate = Date()
            completion(true)
        }
    }
    
    func syncAndMerge(habits: [Habit], completions: [HabitCompletion], completion: @escaping (Result<([Habit], [HabitCompletion]), Error>) -> Void) {
        DispatchQueue.main.async {
            self.isSyncing = true
            self.syncError = nil
        }
        
        let group = DispatchGroup()
        var fetchedHabits: [Habit] = []
        var fetchError: Error?
        
        group.enter()
        fetchAllHabits { habits, error in
            if let error = error {
                fetchError = error
            } else if let habits = habits {
                fetchedHabits = habits
            }
            group.leave()
        }
        
        group.notify(queue: .main) {
            guard fetchError == nil else {
                self.isSyncing = false
                self.syncError = "Failed to fetch from iCloud"
                completion(.failure(fetchError!))
                return
            }
            
            var mergedHabits = habits
            let localHabitIds = Set(habits.map { $0.id })
            
            for remoteHabit in fetchedHabits {
                if !localHabitIds.contains(remoteHabit.id) {
                    mergedHabits.append(remoteHabit)
                }
            }
            
            self.isSyncing = false
            self.lastSyncDate = Date()
            completion(.success((mergedHabits, completions)))
        }
    }
    
    private func recordFromHabit(_ habit: Habit) -> CKRecord {
        let record = CKRecord(recordType: habitRecordType, recordID: CKRecord.ID(recordName: habit.id.uuidString))
        updateRecord(record, with: habit)
        return record
    }
    
    private func updateRecord(_ record: CKRecord, with habit: Habit) {
        record["name"] = habit.name
        record["icon"] = habit.icon
        record["colorHex"] = habit.colorHex
        record["frequency"] = habit.frequency.rawValue
        record["timesPerWeek"] = habit.timesPerWeek
        record["reminderEnabled"] = habit.reminderEnabled
        record["reminderTime"] = habit.reminderTime
        record["createdAt"] = habit.createdAt
        record["isActive"] = habit.isActive
        record["notes"] = habit.notes
    }
    
    private func habitFromRecord(_ record: CKRecord) -> Habit? {
        guard let idString = record.recordID.recordName as String?,
              let id = UUID(uuidString: idString),
              let name = record["name"] as? String,
              let icon = record["icon"] as? String,
              let colorHex = record["colorHex"] as? String,
              let frequencyString = record["frequency"] as? String,
              let frequency = HabitFrequency(rawValue: frequencyString),
              let timesPerWeek = record["timesPerWeek"] as? Int,
              let createdAt = record["createdAt"] as? Date,
              let isActive = record["isActive"] as? Bool else {
            return nil
        }
        
        return Habit(
            id: id,
            name: name,
            icon: icon,
            colorHex: colorHex,
            frequency: frequency,
            timesPerWeek: timesPerWeek,
            reminderTime: record["reminderTime"] as? Date,
            reminderEnabled: record["reminderEnabled"] as? Bool ?? false,
            createdAt: createdAt,
            isActive: isActive,
            notes: record["notes"] as? String
        )
    }
}
