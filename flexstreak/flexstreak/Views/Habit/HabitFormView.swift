import SwiftUI

struct HabitFormView: View {
    let habit: Habit?
    let onSave: (Habit) -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var selectedIcon: String = "star.fill"
    @State private var selectedColorHex: String = "6366F1"
    @State private var selectedFrequency: HabitFrequency = .daily
    @State private var timesPerWeek: Int = 3
    @State private var reminderEnabled: Bool = false
    @State private var reminderTime: Date = Date()
    @State private var notes: String = ""
    
    private let commonIcons = [
        "star.fill", "heart.fill", "figure.walk", "brain.head.profile",
        "book.fill", "drop.fill", "moon.fill", "sun.max.fill",
        "dumbbell.fill", "leaf.fill", "music.note", "pencil",
        "bed.double.fill", "cup.and.saucer.fill", "car.fill", "phone.fill"
    ]
    
    private var isEditing: Bool {
        habit != nil
    }
    
    private var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Name")) {
                    TextField("Habit name", text: $name)
                        .font(.bodyLarge)
                }
                
                Section(header: Text("Icon")) {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 8), spacing: 12) {
                        ForEach(commonIcons, id: \.self) { icon in
                            Button(action: { selectedIcon = icon }) {
                                ZStack {
                                    Circle()
                                        .fill(selectedIcon == icon ? Color.brandPrimary : Color.gray.opacity(0.1))
                                        .frame(width: 40, height: 40)
                                    
                                    Image(systemName: icon)
                                        .foregroundColor(selectedIcon == icon ? .white : .brandTextSecondary)
                                }
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                Section(header: Text("Color")) {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), spacing: 12) {
                        ForEach(Color.habitColors, id: \.hex) { colorInfo in
                            Button(action: { selectedColorHex = colorInfo.hex }) {
                                ZStack {
                                    Circle()
                                        .fill(Color(hex: colorInfo.hex))
                                        .frame(width: 44, height: 44)
                                    
                                    if selectedColorHex == colorInfo.hex {
                                        Image(systemName: "checkmark")
                                            .foregroundColor(.white)
                                            .font(.captionBold)
                                    }
                                }
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                Section(header: Text("Frequency")) {
                    Picker("Frequency", selection: $selectedFrequency) {
                        ForEach(HabitFrequency.allCases) { frequency in
                            HStack {
                                Image(systemName: frequency.icon)
                                Text(frequency.displayName)
                            }
                            .tag(frequency)
                        }
                    }
                    .pickerStyle(.navigationLink)
                    
                    if selectedFrequency == .timesPerWeek {
                        Stepper("\(timesPerWeek) times per week", value: $timesPerWeek, in: 1...7)
                    }
                }
                
                Section(header: Text("Reminder")) {
                    Toggle("Enable Reminder", isOn: $reminderEnabled)
                    
                    if reminderEnabled {
                        DatePicker("Time", selection: $reminderTime, displayedComponents: .hourAndMinute)
                    }
                }
                
                Section(header: Text("Notes (Optional)")) {
                    TextEditor(text: $notes)
                        .frame(minHeight: 80)
                        .font(.bodyLarge)
                }
            }
            .navigationTitle(isEditing ? "Edit Habit" : "New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveHabit()
                    }
                    .disabled(!isValid)
                    .foregroundColor(isValid ? .brandPrimary : .gray)
                }
            }
            .onAppear {
                if let habit = habit {
                    name = habit.name
                    selectedIcon = habit.icon
                    selectedColorHex = habit.colorHex
                    selectedFrequency = habit.frequency
                    timesPerWeek = habit.timesPerWeek
                    reminderEnabled = habit.reminderEnabled
                    reminderTime = habit.reminderTime ?? Date()
                    notes = habit.notes ?? ""
                }
            }
        }
    }
    
    private func saveHabit() {
        let savedHabit = Habit(
            id: habit?.id ?? UUID(),
            name: name.trimmingCharacters(in: .whitespaces),
            icon: selectedIcon,
            colorHex: selectedColorHex,
            frequency: selectedFrequency,
            timesPerWeek: timesPerWeek,
            reminderTime: reminderEnabled ? reminderTime : nil,
            reminderEnabled: reminderEnabled,
            createdAt: habit?.createdAt ?? Date(),
            isActive: true,
            notes: notes.isEmpty ? nil : notes
        )
        
        onSave(savedHabit)
        
        if reminderEnabled {
            NotificationService.shared.updateReminder(for: savedHabit)
        } else if let habit = habit {
            NotificationService.shared.cancelReminder(for: habit)
        }
        
        dismiss()
    }
}

#Preview {
    HabitFormView(habit: nil) { _ in }
}
