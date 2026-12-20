import SwiftUI

/// The whole look of the app. Change a value here and every screen follows.
/// Views must not contain their own colors, fonts, spacing or corner radii.
enum Theme {
    enum Colors {
        static let accent = Color(light: 0x4F46E5, dark: 0x8B85FF)
        static let onAccent = Color(light: 0xFFFFFF, dark: 0x14131F)
        static let background = Color(light: 0xF6F6FA, dark: 0x111116)
        static let surface = Color(light: 0xFFFFFF, dark: 0x1D1D25)
        static let textPrimary = Color(light: 0x17171F, dark: 0xF3F3F8)
        static let textSecondary = Color(light: 0x62626F, dark: 0xA2A2B0)
    }

    enum Fonts {
        static let title = Font.system(.title2, design: .rounded, weight: .bold)
        static let body = Font.system(.body, design: .rounded)
        static let caption = Font.system(.caption, design: .rounded)
        static let icon = Font.system(.title2)
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let s: CGFloat = 8
        static let m: CGFloat = 16
        static let l: CGFloat = 24
    }

    enum Radius {
        static let card: CGFloat = 14
    }

    enum Size {
        static let menuBarWidth: CGFloat = 300
        static let windowWidth: CGFloat = 420
        static let windowHeight: CGFloat = 600
    }
}

extension View {
    /// The standard card look, used for the text field and each row.
    func card() -> some View {
        padding(Theme.Spacing.m)
            .background(Theme.Colors.surface, in: .rect(cornerRadius: Theme.Radius.card))
    }
}

private extension Color {
    /// A color that switches between light and dark mode. Values are 0xRRGGBB.
    init(light: UInt32, dark: UInt32) {
        #if os(macOS)
        self.init(nsColor: NSColor(name: nil) { appearance in
            let isDark = appearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua
            return NSColor(Color(hex: isDark ? dark : light))
        })
        #else
        self.init(uiColor: UIColor { traits in
            UIColor(Color(hex: traits.userInterfaceStyle == .dark ? dark : light))
        })
        #endif
    }

    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
