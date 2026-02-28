import Foundation
import SwiftData

/// Represents a recurring weekly time slot when a practice is available.
@Model
final class Availability {

    var id: UUID = UUID()

    /// ISO weekday: 1 = Monday … 7 = Sunday
    var weekday: Int = 1

    /// Slot start time stored as a Date (only the time component is relevant).
    var vonZeit: Date = Date()

    /// Slot end time stored as a Date (only the time component is relevant).
    var bisZeit: Date = Date()

    @Relationship(inverse: \Practice.availabilities)
    var practice: Practice?

    init(weekday: Int, vonZeit: Date, bisZeit: Date) {
        self.id      = UUID()
        self.weekday = weekday
        self.vonZeit = vonZeit
        self.bisZeit = bisZeit
    }

    // MARK: Convenience

    var weekdayName: String {
        switch weekday {
        case 1: return "Montag"
        case 2: return "Dienstag"
        case 3: return "Mittwoch"
        case 4: return "Donnerstag"
        case 5: return "Freitag"
        case 6: return "Samstag"
        case 7: return "Sonntag"
        default: return "Tag \(weekday)"
        }
    }

    var weekdayShort: String {
        switch weekday {
        case 1: return "Mo"
        case 2: return "Di"
        case 3: return "Mi"
        case 4: return "Do"
        case 5: return "Fr"
        case 6: return "Sa"
        case 7: return "So"
        default: return "\(weekday)"
        }
    }

    var timeRangeDisplay: String {
        let fmt = DateFormatter()
        fmt.dateFormat = "HH:mm"
        return "\(fmt.string(from: vonZeit))–\(fmt.string(from: bisZeit))"
    }

    var displayString: String {
        "\(weekdayName)  \(timeRangeDisplay)"
    }
}
