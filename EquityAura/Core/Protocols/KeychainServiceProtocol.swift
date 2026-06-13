import Foundation

enum KeychainError: LocalizedError {
    case saveFailed(OSStatus)
    case readFailed(OSStatus)
    case deleteFailed(OSStatus)
    case itemNotFound
    case invalidData

    var errorDescription: String? {
        switch self {
        case .saveFailed(let status): return "Keychain save failed: \(status)"
        case .readFailed(let status): return "Keychain read failed: \(status)"
        case .deleteFailed(let status): return "Keychain delete failed: \(status)"
        case .itemNotFound: return "Keychain item not found"
        case .invalidData: return "Invalid keychain data"
        }
    }
}

protocol KeychainServiceProtocol {
    func set(_ data: Data, forKey key: String, accessibility: CFString?) throws
    func set(_ data: Data, forKey key: String) throws
    func data(forKey key: String) throws -> Data
    func delete(forKey key: String) throws
    func setString(_ string: String, forKey key: String) throws
    func string(forKey key: String) throws -> String
    func exists(forKey key: String) -> Bool
    func clearAll() throws
}
