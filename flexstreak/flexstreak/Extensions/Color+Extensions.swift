import SwiftUI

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
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
    
    func toHex() -> String {
        guard let components = UIColor(self).cgColor.components else { return "000000" }
        let r = Int(components[0] * 255)
        let g = Int(components[1] * 255)
        let b = Int(components[2] * 255)
        return String(format: "%02X%02X%02X", r, g, b)
    }
}

extension Color {
    static let brandPrimary = Color(hex: "6366F1")
    static let brandSecondary = Color(hex: "8B5CF6")
    static let brandAccent = Color(hex: "10B981")
    static let brandWarning = Color(hex: "F59E0B")
    static let brandBackground = Color(hex: "FAFAFA")
    static let brandCard = Color(hex: "FFFFFF")
    static let brandText = Color(hex: "1F2937")
    static let brandTextSecondary = Color(hex: "6B7280")
    
    static let habitColors: [(name: String, hex: String)] = [
        ("Indigo", "6366F1"),
        ("Purple", "8B5CF6"),
        ("Blue", "3B82F6"),
        ("Teal", "14B8A6"),
        ("Green", "10B981"),
        ("Amber", "F59E0B"),
        ("Orange", "F97316"),
        ("Red", "EF4444"),
        ("Pink", "EC4899"),
        ("Gray", "6B7280")
    ]
}
