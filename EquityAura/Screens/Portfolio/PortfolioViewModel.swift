import Combine
import Foundation

@MainActor
final class PortfolioViewModel: ObservableObject {
    @Published var isLoading = false

    func loadPortfolio() async {
        isLoading = true
        defer { isLoading = false }
        // TODO: Fetch portfolio data via network/crypto services
        try? await Task.sleep(nanoseconds: 500_000_000)
    }
}
