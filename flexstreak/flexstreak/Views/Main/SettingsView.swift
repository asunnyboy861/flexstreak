import SwiftUI

struct SettingsView: View {
    @StateObject private var notificationService = NotificationService.shared
    @StateObject private var healthKitService = HealthKitService.shared
    @StateObject private var cloudKitService = CloudKitService.shared
    @State private var showingAbout = false
    @State private var showingExportSheet = false
    @State private var showingImportPicker = false
    @State private var exportURL: URL?
    @State private var showingShareSheet = false
    @State private var alertMessage = ""
    @State private var showingAlert = false
    
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Notifications")) {
                    HStack {
                        Image(systemName: "bell.fill")
                            .foregroundColor(.brandPrimary)
                            .frame(width: 28)
                        
                        Text("Notifications")
                            .font(.bodyLarge)
                        
                        Spacer()
                        
                        Text(notificationService.isAuthorized ? "Enabled" : "Disabled")
                            .font(.bodyMedium)
                            .foregroundColor(.brandTextSecondary)
                    }
                    
                    if !notificationService.isAuthorized {
                        Button(action: openSettings) {
                            HStack {
                                Image(systemName: "gear")
                                    .foregroundColor(.brandPrimary)
                                    .frame(width: 28)
                                
                                Text("Open Settings")
                                    .font(.bodyLarge)
                                    .foregroundColor(.brandPrimary)
                            }
                        }
                    }
                }
                
                Section(header: Text("Health Integration")) {
                    if healthKitService.isHealthDataAvailable {
                        Button(action: {
                            healthKitService.requestAuthorization()
                        }) {
                            HStack {
                                Image(systemName: "heart.fill")
                                    .foregroundColor(.red)
                                    .frame(width: 28)
                                
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("HealthKit")
                                        .font(.bodyLarge)
                                        .foregroundColor(.brandText)
                                    
                                    Text(healthKitService.isAuthorized ? "Connected" : "Tap to connect")
                                        .font(.caption)
                                        .foregroundColor(.brandTextSecondary)
                                }
                                
                                Spacer()
                                
                                if healthKitService.isAuthorized {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                }
                            }
                        }
                        
                        if healthKitService.isAuthorized {
                            HStack {
                                Image(systemName: "figure.walk")
                                    .foregroundColor(.orange)
                                    .frame(width: 28)
                                
                                Text("Steps Today")
                                    .font(.bodyLarge)
                                
                                Spacer()
                                
                                Text("\(healthKitService.stepCount)")
                                    .font(.bodyMedium)
                                    .foregroundColor(.brandTextSecondary)
                            }
                            
                            HStack {
                                Image(systemName: "brain.head.profile")
                                    .foregroundColor(.purple)
                                    .frame(width: 28)
                                
                                Text("Mindful Minutes")
                                    .font(.bodyLarge)
                                
                                Spacer()
                                
                                Text("\(healthKitService.mindfulMinutes) min")
                                    .font(.bodyMedium)
                                    .foregroundColor(.brandTextSecondary)
                            }
                        }
                    } else {
                        HStack {
                            Image(systemName: "heart.slash")
                                .foregroundColor(.gray)
                                .frame(width: 28)
                            
                            Text("HealthKit Unavailable")
                                .font(.bodyLarge)
                                .foregroundColor(.brandTextSecondary)
                        }
                    }
                }
                
                Section(header: Text("Cloud Sync")) {
                    if cloudKitService.iCloudAvailable {
                        Button(action: syncNow) {
                            HStack {
                                Image(systemName: "icloud.fill")
                                    .foregroundColor(.blue)
                                    .frame(width: 28)
                                
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("iCloud Sync")
                                        .font(.bodyLarge)
                                        .foregroundColor(.brandText)
                                    
                                    if let lastSync = cloudKitService.lastSyncDate {
                                        Text("Last synced: \(lastSync.formattedTime)")
                                            .font(.caption)
                                            .foregroundColor(.brandTextSecondary)
                                    } else {
                                        Text("Tap to sync your data")
                                            .font(.caption)
                                            .foregroundColor(.brandTextSecondary)
                                    }
                                }
                                
                                Spacer()
                                
                                if cloudKitService.isSyncing {
                                    ProgressView()
                                        .scaleEffect(0.8)
                                }
                            }
                        }
                    } else {
                        HStack {
                            Image(systemName: "icloud.slash")
                                .foregroundColor(.gray)
                                .frame(width: 28)
                            
                            Text("iCloud Unavailable")
                                .font(.bodyLarge)
                                .foregroundColor(.brandTextSecondary)
                        }
                    }
                    
                    if let error = cloudKitService.syncError {
                        HStack {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.orange)
                                .frame(width: 28)
                            
                            Text(error)
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                    }
                }
                
                Section(header: Text("Data Management")) {
                    Button(action: exportToJSON) {
                        HStack {
                            Image(systemName: "square.and.arrow.up")
                                .foregroundColor(.brandPrimary)
                                .frame(width: 28)
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Export Data")
                                    .font(.bodyLarge)
                                    .foregroundColor(.brandPrimary)
                                
                                Text("Export habits and completions as JSON")
                                    .font(.caption)
                                    .foregroundColor(.brandTextSecondary)
                            }
                        }
                    }
                    
                    Button(action: exportToCSV) {
                        HStack {
                            Image(systemName: "doc.text")
                                .foregroundColor(.green)
                                .frame(width: 28)
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Export as CSV")
                                    .font(.bodyLarge)
                                    .foregroundColor(.brandPrimary)
                                
                                Text("Spreadsheet-compatible format")
                                    .font(.caption)
                                    .foregroundColor(.brandTextSecondary)
                            }
                        }
                    }
                }
                
                Section(header: Text("About")) {
                    Button(action: { showingAbout = true }) {
                        HStack {
                            Image(systemName: "info.circle.fill")
                                .foregroundColor(.brandPrimary)
                                .frame(width: 28)
                            
                            Text("About FlexStreak")
                                .font(.bodyLarge)
                                .foregroundColor(.brandText)
                        }
                    }
                    
                    HStack {
                        Image(systemName: "doc.text.fill")
                            .foregroundColor(.brandPrimary)
                            .frame(width: 28)
                        
                        Text("Version")
                            .font(.bodyLarge)
                        
                        Spacer()
                        
                        Text("1.1.0")
                            .font(.bodyMedium)
                            .foregroundColor(.brandTextSecondary)
                    }
                }
                
                Section(footer: Text("FlexStreak helps you build habits with a flexible approach. Celebrate progress, not perfection!")) {
                    EmptyView()
                }
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showingAbout) {
                AboutView()
            }
            .sheet(isPresented: $showingShareSheet) {
                if let url = exportURL {
                    ShareSheet(activityItems: [url])
                }
            }
            .alert("Export", isPresented: $showingAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(alertMessage)
            }
            .onAppear {
                notificationService.checkAuthorizationStatus()
                healthKitService.checkAuthorization()
                cloudKitService.checkiCloudStatus()
            }
        }
    }
    
    private func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url)
        }
    }
    
    private func syncNow() {
        let dataService = DataService.shared
        cloudKitService.syncAllData(
            habits: dataService.habits,
            completions: dataService.completions,
            progress: { _ in },
            completion: { _ in }
        )
    }
    
    private func exportToJSON() {
        do {
            let url = try DataExportService.shared.exportToJSON()
            exportURL = url
            showingShareSheet = true
        } catch {
            alertMessage = error.localizedDescription
            showingAlert = true
        }
    }
    
    private func exportToCSV() {
        do {
            let url = try DataExportService.shared.exportToCSV()
            exportURL = url
            showingShareSheet = true
        } catch {
            alertMessage = error.localizedDescription
            showingAlert = true
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    var activityItems: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 32) {
                    Image(systemName: "flame.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.brandPrimary)
                        .padding(.top, 40)
                    
                    Text("FlexStreak")
                        .font(.displayLarge)
                        .foregroundColor(.brandText)
                    
                    Text("Version 1.1.0")
                        .font(.bodyMedium)
                        .foregroundColor(.brandTextSecondary)
                    
                    VStack(spacing: 16) {
                        FeatureRow(
                            icon: "flame",
                            title: "Flexible Streaks",
                            description: "Build habits with a 70% weekly completion threshold"
                        )
                        
                        FeatureRow(
                            icon: "heart.fill",
                            title: "HealthKit Integration",
                            description: "Sync with Apple Health for automatic tracking"
                        )
                        
                        FeatureRow(
                            icon: "icloud.fill",
                            title: "iCloud Sync",
                            description: "Your habits sync across all your devices"
                        )
                        
                        FeatureRow(
                            icon: "square.grid.2x2",
                            title: "Home Screen Widgets",
                            description: "Track progress right from your home screen"
                        )
                    }
                    .padding(.horizontal, 24)
                    
                    VStack(spacing: 8) {
                        Text("Made with ❤️ for habit builders")
                            .font(.bodyMedium)
                            .foregroundColor(.brandTextSecondary)
                        
                        Text("© 2024 FlexStreak")
                            .font(.caption)
                            .foregroundColor(.brandTextSecondary)
                    }
                    .padding(.top, 20)
                }
            }
            .background(Color.brandBackground)
            .navigationTitle("About")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.brandPrimary)
                .frame(width: 32)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.bodyLarge)
                    .foregroundColor(.brandText)
                
                Text(description)
                    .font(.caption)
                    .foregroundColor(.brandTextSecondary)
            }
            
            Spacer()
        }
    }
}

#Preview {
    SettingsView()
}
