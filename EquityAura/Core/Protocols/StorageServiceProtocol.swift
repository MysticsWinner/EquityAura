import Foundation

/// Abstract storage protocol.
/// Concrete implementation (SwiftData, CoreData, SQLite) to be determined later.
protocol StorageServiceProtocol {
    associatedtype Record: Codable

    func save(_ record: Record) async throws
    func fetch(predicate: NSPredicate?) async throws -> [Record]
    func delete(_ record: Record) async throws
    func deleteAll() async throws
}
