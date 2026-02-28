# TheraCall – iOS App

Native iOS App für die organisierte Therapiesuche in Deutschland.

## Tech Stack
- **SwiftUI** – UI Framework
- **SwiftData** – Persistenz (iOS 17+)
- **Minimum Deployment Target:** iOS 17.0
- **Sprache:** Swift 5.9+

## Dateistruktur

```
TheraCall/
├── TheraCallApp.swift      # App Entry Point, ContentView (TabView), AppOpenOverlay, Design Tokens
├── Models.swift            # SwiftData Models (Practice, Availability, CallAttempt), sect() Logik
├── HomeView.swift          # Home-Tab: Dashboard, HomeSection, PracticeRow, EmergencyCard
├── PracticesView.swift     # Praxen-Tab: Liste, Detail, Formular, TextImport, ImportPreview
├── CallPrepView.swift      # Anruf-Vorbereitung: Aktionen, Ergebnis, Skript, MotivationOverlay
├── GoalView.swift          # Ziel-Tab: Wochenziel, Statistiken
└── SettingsView.swift      # Einstellungen: Profil, Skript-Templates, CallHistoryView
```

## Xcode Setup

1. Neues Xcode-Projekt erstellen: **File → New → Project → App**
   - Product Name: `TheraCall`
   - Interface: `SwiftUI`
   - Language: `Swift`
   - Storage: `SwiftData` (oder None – wir verwalten den Container selbst)

2. Alle `.swift`-Dateien in dieses Verzeichnis legen (Xcode-Projekt-Ordner)

3. In **Project Settings → General**:
   - Minimum Deployments: `iOS 17.0`

4. Optional: Asset Catalog → `tcTeal` Color Set hinzufügen (oder `Color.teal` wird als Fallback genutzt)

## Bekannte Limitierungen im ersten Draft

- `Color("tcTeal")` fällt auf `.teal` zurück (kein Asset Catalog nötig für den Start)
- CSV-Import (File Picker) ist UI-seitig vorbereitet, aber noch nicht verdrahtet
- Push-Notifications (reminderDate) noch nicht implementiert
- Accessibility-Labels noch nicht vollständig

## Architektur-Entscheidungen

### sect() Funktion
Die Kernlogik der App. Weist jeder Praxis exakt eine HomeSect zu, nach strikter Prioritätsreihenfolge (siehe Produktbeschreibung §11.3).

### SwiftData Relationships
- `Practice` → `[Availability]` (cascade delete)
- `Practice` → `[CallAttempt]` (cascade delete)
- Inverse Relationships sind mit `@Relationship(inverse:)` definiert

### @AppStorage Keys
- `userName`, `userInsurance`, `userConcern` → Profil
- `scriptStyle`, `userScript`, `mailboxScript` → Skript-System
- `weeklyGoal` → Wochenziel
- `appOpenCount` → AppOpenOverlay (jeder 3. Start)

## Nächste Schritte (Backlog)
- [ ] CSV File Picker Implementation
- [ ] Push Notifications für reminderDate
- [ ] Praxis-Tags / Typen
- [ ] Statistik-Seiten (Page-Navigation)
- [ ] Exportfunktion (CSV/PDF)
- [ ] OCR/Foto-Import
