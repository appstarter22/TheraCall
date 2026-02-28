import SwiftUI

struct ContentView: View {

    // MARK: AppStorage keys (prepared for later use)
    @AppStorage("userName")       private var userName       = ""
    @AppStorage("insuranceType")  private var insuranceType  = ""
    @AppStorage("scriptStyle")    private var scriptStyle    = ""
    @AppStorage("weeklyGoal")     private var weeklyGoal     = 5
    @AppStorage("scriptTemplate") private var scriptTemplate = ""
    @AppStorage("mailboxTemplate")private var mailboxTemplate = ""
    @AppStorage("appOpenCount")   private var appOpenCount   = 0

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            PracticesView()
                .tabItem {
                    Label("Praxen", systemImage: "cross.case.fill")
                }

            GoalView()
                .tabItem {
                    Label("Ziel", systemImage: "target")
                }

            SettingsView()
                .tabItem {
                    Label("Einstellungen", systemImage: "gearshape.fill")
                }
        }
        .tint(Color.tcTeal)
        .onAppear {
            appOpenCount += 1
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Practice.self, Availability.self, CallAttempt.self],
                        inMemory: true)
}
