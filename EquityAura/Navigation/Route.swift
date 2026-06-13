import Foundation

enum AppRoute: Hashable {
    case dashboard
    case portfolio
    case settings
    case detail(id: String, route: DetailRoute)
}

enum DetailRoute: Hashable {
    case transaction(id: String)
    case holding(id: String)
    case security(id: String)
    case report(id: String)
}
