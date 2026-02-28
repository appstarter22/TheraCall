import SwiftUI

struct PracticesView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Spacer()
                Image(systemName: "cross.case.fill")
                    .font(.system(size: 48))
                    .foregroundStyle(Color.tcTeal)
                Text("Praxen")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.tcTextPrimary)
                Text("Alle Praxen und Anruf-Status kommen hier hin.")
                    .font(.subheadline)
                    .foregroundStyle(Color.tcTextSecondary)
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.tcBackground)
            .navigationTitle("Praxen")
        }
    }
}

#Preview {
    PracticesView()
}
