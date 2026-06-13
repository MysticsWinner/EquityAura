import Foundation
import CryptoKit

enum CryptoError: LocalizedError {
    case encryptionFailed
    case decryptionFailed
    case keyGenerationFailed
    case keyNotFound
    case invalidData

    var errorDescription: String? {
        switch self {
        case .encryptionFailed: return "Encryption failed"
        case .decryptionFailed: return "Decryption failed"
        case .keyGenerationFailed: return "Key generation failed"
        case .keyNotFound: return "Encryption key not found"
        case .invalidData: return "Invalid data for encryption/decryption"
        }
    }
}

protocol CryptoServiceProtocol {
    func encrypt(_ data: Data) throws -> Data
    func decrypt(_ data: Data) throws -> Data
    func generateKey() throws -> SymmetricKey
    func storeKey(_ key: SymmetricKey, withTag tag: String) throws
    func retrieveKey(withTag tag: String) throws -> SymmetricKey
    func deleteKey(withTag tag: String) throws
}
