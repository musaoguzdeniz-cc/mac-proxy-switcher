import SwiftUI

enum AppearanceTheme: String, CaseIterable {
    case obsidian
    case royalBlue = "royal-blue"
    case bubblegum
    case aquaJade = "aqua-jade"

    var name: String {
        switch self {
        case .obsidian: "Obsidian"
        case .royalBlue: "Royal Blue"
        case .bubblegum: "Bubblegum"
        case .aquaJade: "Aqua Jade"
        }
    }

    private var palette: (background: UInt32, accent: UInt32, secondary: UInt32, text: UInt32, onAccent: UInt32) {
        switch self {
        case .obsidian: (0x111217, 0xEF233C, 0xDFE5EB, 0xDFE5EB, 0x08090B)
        case .royalBlue: (0x21232E, 0x105BFF, 0xFE8500, 0xF1F4FA, 0xFFFFFF)
        case .bubblegum: (0xF0F0F0, 0x105BFF, 0xFFC1CC, 0x202538, 0xFFFFFF)
        case .aquaJade: (0x171F44, 0x74FFED, 0xFE81D1, 0xEAF0FF, 0x171F44)
        }
    }

    var colorScheme: ColorScheme { self == .bubblegum ? .light : .dark }
    var background: Color { Color(srgb: palette.background) }
    var accent: Color { Color(srgb: palette.accent) }
    var secondary: Color { Color(srgb: palette.secondary) }
    var text: Color { Color(srgb: palette.text) }
    var onAccent: Color { Color(srgb: palette.onAccent) }
    var error: Color { Color(srgb: self == .bubblegum ? 0xA62B3E : 0xFF9FA4) }
}

private extension Color {
    init(srgb value: UInt32) {
        self.init(.sRGB, red: Double((value >> 16) & 0xFF) / 255,
                  green: Double((value >> 8) & 0xFF) / 255,
                  blue: Double(value & 0xFF) / 255)
    }
}

struct ThemedPrimaryButton: ButtonStyle {
    let theme: AppearanceTheme
    @Environment(\.isEnabled) private var enabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .foregroundStyle(theme.onAccent)
            .background(theme.accent, in: RoundedRectangle(cornerRadius: 5))
            .opacity(enabled ? (configuration.isPressed ? 0.8 : 1) : 0.48)
    }
}
