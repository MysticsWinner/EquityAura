import SwiftUI

struct PortfolioView: View {
    @StateObject private var viewModel = PortfolioViewModel()

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Loading...")
            } else {
                VStack(spacing: 16) {
                    Image(systemName: "briefcase.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(.tint)

                    Text("Portfolio")
                        .font(.title)
                        .fontWeight(.semibold)

                    Text("Your holdings and transactions will appear here.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding()
            }
        }
        .navigationTitle("Portfolio")
        .task { await viewModel.loadPortfolio() }
    }
}
