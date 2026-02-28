import Foundation
import SwiftData

/// Records a single call attempt to a practice.
@Model
final class CallAttempt {

    var id: UUID = UUID()

    /// When the call was made.
    var datum: Date = Date()

    /// The primary outcome or result of the attempt.
    var outcome: CallOutcome = CallOutcome.notReached

    /// Optional: the action that occurred (e.g. reached / voicemail)
    /// when `outcome` holds a conversation result.
    var aktion: CallOutcome? = nil

    /// Free-text notes about the call.
    var notes: String = ""

    /// Optional follow-up reminder date.
    var reminderDate: Date? = nil

    @Relationship(inverse: \Practice.callAttempts)
    var practice: Practice?

    init(
        datum: Date = Date(),
        outcome: CallOutcome,
        aktion: CallOutcome? = nil,
        notes: String = "",
        reminderDate: Date? = nil
    ) {
        self.id           = UUID()
        self.datum        = datum
        self.outcome      = outcome
        self.aktion       = aktion
        self.notes        = notes
        self.reminderDate = reminderDate
    }

    // MARK: Convenience

    var formattedDate: String {
        let fmt = DateFormatter()
        fmt.locale    = Locale(identifier: "de_DE")
        fmt.dateStyle = .short
        fmt.timeStyle = .short
        return fmt.string(from: datum)
    }
}
