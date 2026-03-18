import Foundation
import HealthKit

final class HealthKitService: ObservableObject {
    static let shared = HealthKitService()
    
    private let healthStore = HKHealthStore()
    
    @Published var isAuthorized = false
    @Published var stepCount: Int = 0
    @Published var activeEnergy: Double = 0
    @Published var exerciseMinutes: Int = 0
    @Published var mindfulMinutes: Int = 0
    @Published var sleepHours: Double = 0
    
    private init() {
        checkAuthorization()
    }
    
    var isHealthDataAvailable: Bool {
        HKHealthStore.isHealthDataAvailable()
    }
    
    func checkAuthorization() {
        guard isHealthDataAvailable else {
            isAuthorized = false
            return
        }
        
        healthStore.getRequestStatusForAuthorization(toShare: typesToShare, read: typesToRead) { [weak self] status, _ in
            DispatchQueue.main.async {
                self?.isAuthorized = status == .unnecessary
            }
        }
    }
    
    func requestAuthorization() {
        guard isHealthDataAvailable else { return }
        
        healthStore.requestAuthorization(toShare: typesToShare, read: typesToRead) { [weak self] success, _ in
            DispatchQueue.main.async {
                self?.isAuthorized = success
                if success {
                    self?.fetchTodayData()
                }
            }
        }
    }
    
    private var typesToRead: Set<HKObjectType> {
        let types: [HKObjectType?] = [
            HKObjectType.quantityType(forIdentifier: .stepCount),
            HKObjectType.quantityType(forIdentifier: .activeEnergyBurned),
            HKObjectType.quantityType(forIdentifier: .appleExerciseTime),
            HKObjectType.categoryType(forIdentifier: .mindfulSession),
            HKObjectType.categoryType(forIdentifier: .sleepAnalysis)
        ]
        return Set(types.compactMap { $0 })
    }
    
    private var typesToShare: Set<HKSampleType> {
        let types: [HKSampleType?] = [
            HKSampleType.quantityType(forIdentifier: .stepCount),
            HKSampleType.quantityType(forIdentifier: .activeEnergyBurned),
            HKSampleType.categoryType(forIdentifier: .mindfulSession),
            HKSampleType.categoryType(forIdentifier: .sleepAnalysis)
        ]
        return Set(types.compactMap { $0 })
    }
    
    func fetchTodayData() {
        fetchStepCount()
        fetchActiveEnergy()
        fetchExerciseMinutes()
        fetchMindfulMinutes()
        fetchSleepAnalysis()
    }
    
    private func fetchStepCount() {
        guard let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount) else { return }
        
        let now = Date()
        let startOfDay = Calendar.current.startOfDay(for: now)
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: now, options: .strictStartDate)
        
        let query = HKStatisticsQuery(quantityType: stepType, quantitySamplePredicate: predicate, options: .cumulativeSum) { [weak self] _, result, _ in
            guard let result = result, let sum = result.sumQuantity() else { return }
            let steps = sum.doubleValue(for: HKUnit.count())
            DispatchQueue.main.async {
                self?.stepCount = Int(steps)
            }
        }
        
        healthStore.execute(query)
    }
    
    private func fetchActiveEnergy() {
        guard let energyType = HKQuantityType.quantityType(forIdentifier: .activeEnergyBurned) else { return }
        
        let now = Date()
        let startOfDay = Calendar.current.startOfDay(for: now)
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: now, options: .strictStartDate)
        
        let query = HKStatisticsQuery(quantityType: energyType, quantitySamplePredicate: predicate, options: .cumulativeSum) { [weak self] _, result, _ in
            guard let result = result, let sum = result.sumQuantity() else { return }
            let energy = sum.doubleValue(for: HKUnit.kilocalorie())
            DispatchQueue.main.async {
                self?.activeEnergy = energy
            }
        }
        
        healthStore.execute(query)
    }
    
    private func fetchExerciseMinutes() {
        guard let exerciseType = HKQuantityType.quantityType(forIdentifier: .appleExerciseTime) else { return }
        
        let now = Date()
        let startOfDay = Calendar.current.startOfDay(for: now)
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: now, options: .strictStartDate)
        
        let query = HKStatisticsQuery(quantityType: exerciseType, quantitySamplePredicate: predicate, options: .cumulativeSum) { [weak self] _, result, _ in
            guard let result = result, let sum = result.sumQuantity() else { return }
            let minutes = sum.doubleValue(for: HKUnit.minute())
            DispatchQueue.main.async {
                self?.exerciseMinutes = Int(minutes)
            }
        }
        
        healthStore.execute(query)
    }
    
    private func fetchMindfulMinutes() {
        guard let mindfulType = HKCategoryType.categoryType(forIdentifier: .mindfulSession) else { return }
        
        let now = Date()
        let startOfDay = Calendar.current.startOfDay(for: now)
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: now, options: .strictStartDate)
        
        let query = HKSampleQuery(sampleType: mindfulType, predicate: predicate, limit: 100, sortDescriptors: nil) { [weak self] _, samples, _ in
            guard let samples = samples else { return }
            
            var totalMinutes: Double = 0
            for sample in samples {
                let duration = sample.endDate.timeIntervalSince(sample.startDate) / 60
                totalMinutes += duration
            }
            
            DispatchQueue.main.async {
                self?.mindfulMinutes = Int(totalMinutes)
            }
        }
        
        healthStore.execute(query)
    }
    
    private func fetchSleepAnalysis() {
        guard let sleepType = HKCategoryType.categoryType(forIdentifier: .sleepAnalysis) else { return }
        
        let now = Date()
        let calendar = Calendar.current
        guard let yesterday = calendar.date(byAdding: .day, value: -1, to: now) else { return }
        
        let predicate = HKQuery.predicateForSamples(withStart: yesterday, end: now, options: .strictStartDate)
        
        let query = HKSampleQuery(sampleType: sleepType, predicate: predicate, limit: 100, sortDescriptors: nil) { [weak self] _, samples, _ in
            guard let samples = samples as? [HKCategorySample] else { return }
            
            var totalSleep: Double = 0
            for sample in samples {
                if #available(iOS 16.0, *) {
                    if sample.value == HKCategoryValueSleepAnalysis.asleepUnspecified.rawValue {
                        let sleepDuration = sample.endDate.timeIntervalSince(sample.startDate) / 3600
                        totalSleep += sleepDuration
                    }
                } else {
                    if sample.value == HKCategoryValueSleepAnalysis.asleep.rawValue {
                        let sleepDuration = sample.endDate.timeIntervalSince(sample.startDate) / 3600
                        totalSleep += sleepDuration
                    }
                }
            }
            
            DispatchQueue.main.async {
                self?.sleepHours = totalSleep
            }
        }
        
        healthStore.execute(query)
    }
    
    func saveMindfulSession(duration: TimeInterval, completion: @escaping (Bool) -> Void) {
        guard let mindfulType = HKCategoryType.categoryType(forIdentifier: .mindfulSession) else {
            completion(false)
            return
        }
        
        let now = Date()
        let startDate = now.addingTimeInterval(-duration)
        
        let sample = HKCategorySample(type: mindfulType, value: 0, start: startDate, end: now)
        
        healthStore.save(sample) { success, _ in
            DispatchQueue.main.async {
                completion(success)
                if success {
                    self.fetchMindfulMinutes()
                }
            }
        }
    }
    
    func checkHabitCompletion(habit: Habit) -> Bool {
        switch habit.icon {
        case "figure.walk", "flame.fill":
            return stepCount >= 10000
        case "brain.head.profile":
            return mindfulMinutes >= 10
        case "moon.fill", "bed.double.fill":
            return sleepHours >= 7
        default:
            return false
        }
    }
}
