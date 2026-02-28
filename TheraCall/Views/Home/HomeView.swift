import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Spacer()
                Image(systemName: "house.fill")
                    .font(.system(size: 48))
                    .foregroundStyle(Color.tcTeal)
                Text("Home")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.tcTextPrimary)
                Text("Dein Überblick kommt hier hin.")
                    .font(.subheadline)
                    .foregroundStyle(Color.tcTextSecondary)
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.tcBackground)
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeView()
}
