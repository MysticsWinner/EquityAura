import Foundation
import CryptoKit
import LocalAuthentication

final class CryptoService: CryptoServiceProtocol {
    private let keychainService: KeychainServiceProtocol
    private let keyTag = "com.equityaura.encryptionKey"

    init(keychainService: KeychainServiceProtocol) {
        self.keychainService = keychainService
    }

    func encrypt(_ data: Data) throws -> Data {
        let key = try getOrCreateKey()
        let sealedBox = try AES.GCM.seal(data, using: key)
        guard let combined = sealedBox.combined else {
            throw CryptoError.encryptionFailed
        }
        return combined
    }

    func decrypt(_ data: Data) throws -> Data {
        let key = try getOrCreateKey()
        let sealedBox = try AES.GCM.SealedBox(combined: data)
        return try AES.GCM.open(sealedBox, using: key)
    }

    func generateKey() throws -> SymmetricKey {
        return SymmetricKey(size: .bits256)
    }

    func storeKey(_ key: SymmetricKey, withTag tag: String) throws {
        let keyData = key.withUnsafeBytes { Data(Array($0)) }
        try keychainService.set(keyData, forKey: tag)
    }

    func retrieveKey(withTag tag: String) throws -> SymmetricKey {
        let keyData = try keychainService.data(forKey: tag)
        return SymmetricKey(data: keyData)
    }

    func deleteKey(withTag tag: String) throws {
        try keychainService.delete(forKey: tag)
    }

    private func getOrCreateKey() throws -> SymmetricKey {
        if let existingKey = try? retrieveKey(withTag: keyTag) {
            return existingKey
        }
        let newKey = try generateKey()
        try storeKey(newKey, withTag: keyTag)
        return newKey
    }
}
