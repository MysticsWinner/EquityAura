import SwiftUI

struct DashboardView: View {
    @StateObject private var viewModel = DashboardViewModel()

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Loading...")
            } else {
                VStack(spacing: 16) {
                    Image(systemName: "chart.pie.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(.tint)

                    Text("Dashboard")
                        .font(.title)
                        .fontWeight(.semibold)

                    Text("Your portfolio summary will appear here.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding()
            }
        }
        .navigationTitle("Dashboard")
        .task { await viewModel.loadDashboard() }
    }
}
