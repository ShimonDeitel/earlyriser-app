import SwiftUI

/// Bespoke palette + type for Earlyriser - Sunrise Alarm Log.
enum Theme {
    static let background = Color(hex: "#1A100A")
    static let primary = Color(hex: "#8C4A2F")
    static let secondary = Color(hex: "#C97B4A")
    static let accent = Color(hex: "#FFB347")
    static let cardBackground = Color(hex: "#1A100A").opacity(0.6)

    static let titleFont = Font.custom("Palatino", size: 28).weight(.bold)
    static let headlineFont = Font.custom("Palatino", size: 18).weight(.semibold)
    static let bodyFont = Font.custom("Palatino", size: 16)
    static let captionFont = Font.custom("Palatino", size: 13)
}

extension Color {
    init(hex: String) {
        let hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255.0
        let g = Double((rgb >> 8) & 0xFF) / 255.0
        let b = Double(rgb & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
