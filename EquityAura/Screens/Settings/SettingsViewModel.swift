import Combine
import Foundation

@MainActor
final class SettingsViewModel: ObservableObject {
    @Published var isLocking = false

    private let appRouter: AppRouter

    init(appRouter: AppRouter) {
        self.appRouter = appRouter
    }

    func lockApp() {
        isLocking = true
        appRouter.lock()
    }
}
