import Foundation
import SwiftData

/// A therapy practice (Praxis) that can be called.
@Model
final class Practice {

    var id: UUID = UUID()
    var name: String = ""
    var phone: String = ""
    var email: String = ""
    var notes: String = ""

    /// Custom call script that overrides the global template.
    var scriptOverride: String? = nil

    /// Scheduled date for the next call attempt.
    var scheduledCallDate: Date? = nil

    /// Marks that a callback from this practice is pending.
    var needsCallback: Bool = false

    /// Marks that this practice should be planned/called next.
    var toPlan: Bool = false

    @Relationship(deleteRule: .cascade)
    var availabilities: [Availability] = []

    @Relationship(deleteRule: .cascade)
    var callAttempts: [CallAttempt] = []

    init(
        name: String,
        phone: String,
        email: String = "",
        notes: String = ""
    ) {
        self.id    = UUID()
        self.name  = name
        self.phone = phone
        self.email = email
        self.notes = notes
    }

    // MARK: Derived helpers

    var lastAttempt: CallAttempt? {
        callAttempts.sorted { $0.datum > $1.datum }.first
    }

    var sortedAttempts: [CallAttempt] {
        callAttempts.sorted { $0.datum > $1.datum }
    }

    var sortedAvailabilities: [Availability] {
        availabilities.sorted {
            if $0.weekday != $1.weekday { return $0.weekday < $1.weekday }
            return $0.vonZeit < $1.vonZeit
        }
    }

    /// True if the practice has a slot scheduled for today.
    var hasTodaySlot: Bool {
        let todayWeekday = Calendar.current.isoDayOfWeek(for: Date())
        return availabilities.contains { $0.weekday == todayWeekday }
    }

    var todaySlots: [Availability] {
        let todayWeekday = Calendar.current.isoDayOfWeek(for: Date())
        return availabilities
            .filter { $0.weekday == todayWeekday }
            .sorted { $0.vonZeit < $1.vonZeit }
    }
}

// MARK: - Calendar helper

private extension Calendar {
    /// Returns ISO weekday (1 = Monday … 7 = Sunday) for a given date.
    func isoDayOfWeek(for date: Date) -> Int {
        let gregDay = component(.weekday, from: date)  // 1 = Sun, 7 = Sat
        return gregDay == 1 ? 7 : gregDay - 1
    }
}
