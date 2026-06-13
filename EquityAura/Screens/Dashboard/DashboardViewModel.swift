import Combine
import Foundation

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published var isLoading = false

    func loadDashboard() async {
        isLoading = true
        defer { isLoading = false }
        // TODO: Fetch dashboard data via network/crypto services
        try? await Task.sleep(nanoseconds: 500_000_000)
    }
}
