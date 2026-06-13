import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int, data: Data?)
    case decodingFailed(Error)
    case encodingFailed(Error)
    case noData
    case unauthorized
    case serverError(String)
    case cancelled

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL"
        case .invalidResponse: return "Invalid response from server"
        case .httpError(let code, _): return "HTTP error: \(code)"
        case .decodingFailed(let error): return "Decoding failed: \(error.localizedDescription)"
        case .encodingFailed(let error): return "Encoding failed: \(error.localizedDescription)"
        case .noData: return "No data received"
        case .unauthorized: return "Unauthorized request"
        case .serverError(let msg): return "Server error: \(msg)"
        case .cancelled: return "Request was cancelled"
        }
    }
}

protocol NetworkServiceProtocol {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
    func requestData(_ endpoint: Endpoint) async throws -> Data
    func requestWithResponse(_ endpoint: Endpoint) async throws -> (Data, HTTPURLResponse)
}

struct Endpoint {
    let baseURL: URL
    let path: String
    let method: HTTPMethod
    let headers: [String: String]
    let queryItems: [URLQueryItem]
    let body: Data?
    let timeout: TimeInterval
    let cachePolicy: NSURLRequest.CachePolicy

    init(
        baseURL: URL,
        path: String,
        method: HTTPMethod = .get,
        headers: [String: String] = [:],
        queryItems: [URLQueryItem] = [],
        body: Data? = nil,
        timeout: TimeInterval = 30,
        cachePolicy: NSURLRequest.CachePolicy = .useProtocolCachePolicy
    ) {
        self.baseURL = baseURL
        self.path = path
        self.method = method
        self.headers = headers
        self.queryItems = queryItems
        self.body = body
        self.timeout = timeout
        self.cachePolicy = cachePolicy
    }
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}
