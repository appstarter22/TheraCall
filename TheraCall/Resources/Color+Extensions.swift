import SwiftUI

// MARK: - TheraCall Design System
//
// Extracted from the VetCRM reference screenshots:
//   • Primary teal accent  ~#2BAD9E  (buttons, active tabs, badges)
//   • Dark sidebar bg      ~#1A2E2A  (dark panels / rich backgrounds)
//   • App background       ~#F4F6F5  (light gray-green page bg)
//   • Card background      #FFFFFF   (card surfaces)
//   • Text primary         ~#111827  (headings, body)
//   • Text secondary       ~#6B7280  (labels, captions)
//   • Indigo accent        ~#4F46E5  (emergency / urgent highlights)
//   • Corner radius                  16–20 pt for cards

extension Color {

    // MARK: Brand / Accent

    /// Primary teal accent – used for CTAs, active states, badges.
    static let tcTeal = Color(red: 0.17, green: 0.68, blue: 0.62)   // ~#2BAD9E

    /// Deep teal – used for dark backgrounds, sidebar tint.
    static let tcTealDark = Color(red: 0.10, green: 0.18, blue: 0.16) // ~#1A2E2A

    /// Indigo – used for emergency cards and urgent-state highlights.
    static let tcIndigo = Color(red: 0.31, green: 0.27, blue: 0.90)  // ~#4F46E5

    // MARK: Backgrounds

    /// Page / screen background (light gray-green).
    static let tcBackground = Color(red: 0.96, green: 0.97, blue: 0.96) // ~#F4F6F5

    /// Card / panel surface (white).
    static let tcCard = Color.white

    /// Light teal tint used for icon backgrounds and avatar placeholders.
    static let tcTealLight = Color(red: 0.87, green: 0.96, blue: 0.95) // ~#DEF5F2

    // MARK: Text

    /// Primary text – headings and body copy.
    static let tcTextPrimary = Color(red: 0.07, green: 0.09, blue: 0.15) // ~#111827

    /// Secondary text – labels, captions, helper text.
    static let tcTextSecondary = Color(red: 0.42, green: 0.45, blue: 0.50) // ~#6B7280

    // MARK: Semantic / Status

    /// Success green (e.g. "Confirmed" badge).
    static let tcSuccess = Color(red: 0.13, green: 0.77, blue: 0.37) // ~#22C55E

    /// Warning amber (e.g. "Scheduled" badge).
    static let tcWarning = Color(red: 0.96, green: 0.62, blue: 0.15) // ~#F59E26

    /// Error / destructive red.
    static let tcError = Color(red: 0.94, green: 0.27, blue: 0.27)   // ~#EF4444

    /// Neutral gray for subtle badges and dividers.
    static let tcNeutral = Color(red: 0.87, green: 0.89, blue: 0.91) // ~#DDE3E8

    // MARK: Separator / Border

    /// Light border / divider line.
    static let tcBorder = Color(red: 0.90, green: 0.92, blue: 0.92)  // ~#E5EBEB
}

// MARK: - Design Tokens

enum TC {
    /// Card corner radius (matches VetCRM ~16–20 pt).
    static let cardRadius: CGFloat = 16

    /// Inner-element corner radius (chips, tags).
    static let chipRadius: CGFloat = 8

    /// Standard card shadow.
    static let cardShadow = Shadow(color: Color.black.opacity(0.06),
                                   radius: 8, x: 0, y: 2)

    /// Standard horizontal page padding.
    static let pagePadding: CGFloat = 20

    struct Shadow {
        let color: Color
        let radius: CGFloat
        let x: CGFloat
        let y: CGFloat
    }
}

// MARK: - Convenience View Modifier

struct TCCardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(Color.tcCard)
            .clipShape(RoundedRectangle(cornerRadius: TC.cardRadius, style: .continuous))
            .shadow(color: TC.cardShadow.color,
                    radius: TC.cardShadow.radius,
                    x: TC.cardShadow.x,
                    y: TC.cardShadow.y)
    }
}

extension View {
    /// Applies the standard TheraCall card surface style.
    func tcCardStyle() -> some View {
        modifier(TCCardStyle())
    }
}
