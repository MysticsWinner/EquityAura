import Combine
import Foundation
import SwiftUI

@MainActor
final class TabRouter: ObservableObject {
    enum Tab: Int, Hashable, CaseIterable {
        case dashboard = 0
        case portfolio = 1
        case settings = 2

        var title: String {
            switch self {
            case .dashboard: return "Dashboard"
            case .portfolio: return "Portfolio"
            case .settings: return "Settings"
            }
        }

        var icon: String {
            switch self {
            case .dashboard: return "house.fill"
            case .portfolio: return "briefcase.fill"
            case .settings: return "gearshape.fill"
            }
        }
    }

    @Published var selectedTab: Tab = .dashboard
    @Published var dashboardPath: [AppRoute] = []
    @Published var portfolioPath: [AppRoute] = []
    @Published var settingsPath: [AppRoute] = []
}
