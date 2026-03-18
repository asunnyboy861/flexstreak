import SwiftUI

struct ProgressRing: View {
    var progress: Double
    var lineWidth: CGFloat = 12
    var size: CGFloat = 150
    var showPercentage: Bool = true
    var color: Color = .brandAccent
    var showGlow: Bool = true
    
    @State private var animatedProgress: Double = 0
    
    var body: some View {
        ZStack {
            if showGlow {
                Circle()
                    .stroke(color.opacity(0.2), lineWidth: lineWidth + 4)
                    .blur(radius: 4)
            }
            
            Circle()
                .stroke(Color.gray.opacity(0.15), lineWidth: lineWidth)
            
            Circle()
                .trim(from: 0, to: animatedProgress)
                .stroke(
                    color.gradient,
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .shadow(color: color.opacity(0.4), radius: 4, x: 0, y: 0)
            
            if showPercentage {
                VStack(spacing: 4) {
                    Text("\(Int(progress * 100))%")
                        .font(.displayMedium)
                        .foregroundColor(.brandText)
                        .contentTransition(.numericText())
                    
                    Text("Today's Progress")
                        .font(.caption)
                        .foregroundColor(.brandTextSecondary)
                }
            }
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7).delay(0.2)) {
                animatedProgress = progress
            }
        }
        .onChange(of: progress) { _, newValue in
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                animatedProgress = newValue
            }
            
            if newValue >= 1.0 && animatedProgress < 1.0 {
                celebrateCompletion()
            }
        }
    }
    
    private func celebrateCompletion() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
}

struct MiniProgressRing: View {
    var progress: Double
    var size: CGFloat = 44
    var lineWidth: CGFloat = 4
    var color: Color = .brandAccent
    var icon: String? = nil
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.15), lineWidth: lineWidth)
            
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    color,
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
            
            if let icon = icon {
                Image(systemName: icon)
                    .font(.caption)
                    .foregroundColor(color)
            }
        }
        .frame(width: size, height: size)
    }
}

struct CircularProgressView: View {
    var progress: Double
    var lineWidth: CGFloat = 8
    var size: CGFloat = 100
    var color: Color = .brandAccent
    var label: String? = nil
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.15), lineWidth: lineWidth)
            
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    color.gradient,
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
            
            VStack(spacing: 2) {
                Text("\(Int(progress * 100))%")
                    .font(.titleMedium)
                    .foregroundColor(.brandText)
                
                if let label = label {
                    Text(label)
                        .font(.caption2)
                        .foregroundColor(.brandTextSecondary)
                }
            }
        }
        .frame(width: size, height: size)
    }
}

struct WeeklyProgressRing: View {
    var days: [Bool]
    var size: CGFloat = 120
    var color: Color = .brandAccent
    
    private var completedDays: Int {
        days.filter { $0 }.count
    }
    
    private var progress: Double {
        Double(completedDays) / Double(days.count)
    }
    
    var body: some View {
        ZStack {
            ForEach(0..<7, id: \.self) { index in
                let angle = Double(index) * (360.0 / 7.0) - 90
                let isCompleted = days[index]
                
                Circle()
                    .trim(from: 0, to: 0.12)
                    .stroke(
                        isCompleted ? color : Color.gray.opacity(0.15),
                        style: StrokeStyle(lineWidth: 8, lineCap: .round)
                    )
                    .rotationEffect(.degrees(angle))
            }
            
            VStack(spacing: 2) {
                Text("\(completedDays)/7")
                    .font(.titleMedium)
                    .foregroundColor(.brandText)
                
                Text("This Week")
                    .font(.caption2)
                    .foregroundColor(.brandTextSecondary)
            }
        }
        .frame(width: size, height: size)
    }
}

#Preview("Progress Ring") {
    VStack(spacing: 40) {
        ProgressRing(progress: 0.75)
        
        HStack(spacing: 20) {
            MiniProgressRing(progress: 0.6, icon: "flame.fill")
            MiniProgressRing(progress: 1.0, color: .green, icon: "checkmark")
            MiniProgressRing(progress: 0.3, color: .orange)
        }
        
        CircularProgressView(progress: 0.85, label: "Complete")
        
        WeeklyProgressRing(days: [true, true, false, true, true, false, false])
    }
    .padding()
    .background(Color.brandBackground)
}
