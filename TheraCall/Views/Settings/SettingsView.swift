import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Spacer()
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 48))
                    .foregroundStyle(Color.tcTeal)
                Text("Einstellungen")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.tcTextPrimary)
                Text("Skript, Versicherung & mehr kommen hier hin.")
                    .font(.subheadline)
                    .foregroundStyle(Color.tcTextSecondary)
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.tcBackground)
            .navigationTitle("Einstellungen")
        }
    }
}

#Preview {
    SettingsView()
}
