import Foundation

/// All possible outcomes / actions for a call attempt.
enum CallOutcome: String, Codable, CaseIterable, Identifiable {

    // MARK: Aktionen (what happened during the call)
    case notReached    = "notReached"
    case reached       = "reached"
    case voicemail     = "voicemail"
    case callBackLater = "callBackLater"

    // MARK: Ergebnisse (result of the conversation)
    case waitlist          = "waitlist"
    case appointmentIntro  = "appointmentIntro"
    case appointmentMeet   = "appointmentMeet"
    case appointmentFull   = "appointmentFull"

    var id: String { rawValue }

    // MARK: Display

    var label: String {
        switch self {
        case .notReached:       return "Nicht erreicht"
        case .reached:          return "Erreicht"
        case .voicemail:        return "Auf Mailbox gesprochen"
        case .callBackLater:    return "Rückruf erwartet"
        case .waitlist:         return "Warteliste"
        case .appointmentIntro: return "Erstgespräch vereinbart"
        case .appointmentMeet:  return "Kennenlerngespräch"
        case .appointmentFull:  return "Therapieplatz erhalten"
        }
    }

    var emoji: String {
        switch self {
        case .notReached:       return "📵"
        case .reached:          return "✅"
        case .voicemail:        return "📭"
        case .callBackLater:    return "🔄"
        case .waitlist:         return "📋"
        case .appointmentIntro: return "📅"
        case .appointmentMeet:  return "🤝"
        case .appointmentFull:  return "🎉"
        }
    }

    // MARK: Classification

    /// True for outcomes that represent real progress toward a therapy place.
    var isPositiveResult: Bool {
        switch self {
        case .waitlist, .appointmentIntro, .appointmentMeet, .appointmentFull:
            return true
        default:
            return false
        }
    }

    /// True for call actions (what happened), false for conversation results.
    var isAction: Bool {
        switch self {
        case .notReached, .reached, .voicemail, .callBackLater:
            return true
        default:
            return false
        }
    }

    // MARK: Grouped collections

    static var aktionen: [CallOutcome]   { [.notReached, .reached, .voicemail, .callBackLater] }
    static var ergebnisse: [CallOutcome] { [.waitlist, .appointmentIntro, .appointmentMeet, .appointmentFull] }
}
