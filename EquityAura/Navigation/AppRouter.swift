import Combine
import Foundation
import SwiftUI

@MainActor
final class AppRouter: ObservableObject {
    enum AuthState {
        case locked
        case unlocked
    }

    @Published var authState: AuthState = .locked
    @Published var showLockScreen = true

    func authenticate() async {
        let deps = AppDependencies.shared
        do {
            let success = try await deps.biometricService.authenticate(reason: "Authenticate to access EquityAura")
            if success {
                authState = .unlocked
                showLockScreen = false
            }
        } catch {
            showLockScreen = true
        }
    }

    func lock() {
        authState = .locked
        showLockScreen = true
    }
}
