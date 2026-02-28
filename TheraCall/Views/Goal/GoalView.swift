import SwiftUI

struct GoalView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Spacer()
                Image(systemName: "target")
                    .font(.system(size: 48))
                    .foregroundStyle(Color.tcTeal)
                Text("Ziel")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.tcTextPrimary)
                Text("Dein Wochenfortschritt kommt hier hin.")
                    .font(.subheadline)
                    .foregroundStyle(Color.tcTextSecondary)
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.tcBackground)
            .navigationTitle("Ziel")
        }
    }
}

#Preview {
    GoalView()
}
