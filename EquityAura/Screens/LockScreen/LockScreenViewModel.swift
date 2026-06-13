import Combine
import Foundation

@MainActor
final class LockScreenViewModel: ObservableObject {
    @Published var isAuthenticating = false
    @Published var errorMessage: String?
    @Published var biometricTypeName: String = "Face ID"

    private let appRouter: AppRouter

    init(appRouter: AppRouter) {
        self.appRouter = appRouter
        self.biometricTypeName = AppDependencies.shared.biometricService.biometryType.localizedName
    }

    func authenticate() async {
        isAuthenticating = true
        errorMessage = nil
        await appRouter.authenticate()
        if appRouter.authState == .locked {
            errorMessage = "Authentication failed. Try again."
        }
        isAuthenticating = false
    }
}
