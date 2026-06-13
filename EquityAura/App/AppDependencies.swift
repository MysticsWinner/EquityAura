import Combine
import Foundation

final class AppDependencies: ObservableObject {
    let keychainService: KeychainServiceProtocol
    let cryptoService: CryptoServiceProtocol
    let biometricService: BiometricServiceProtocol
    let networkService: NetworkServiceProtocol

    let appRouter: AppRouter
    let tabRouter: TabRouter

    static let shared = AppDependencies()

    private init() {
        let keychain = KeychainService()
        self.keychainService = keychain
        self.cryptoService = CryptoService(keychainService: keychain)
        self.biometricService = BiometricService()
        self.networkService = NetworkService()
        self.appRouter = AppRouter()
        self.tabRouter = TabRouter()
    }
}
