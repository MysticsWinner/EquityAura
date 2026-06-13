import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var tabRouter: TabRouter

    var body: some View {
        TabView(selection: $tabRouter.selectedTab) {
            NavigationStack(path: $tabRouter.dashboardPath) {
                DashboardView()
            }
            .tabItem {
                Label(TabRouter.Tab.dashboard.title, systemImage: TabRouter.Tab.dashboard.icon)
            }
            .tag(TabRouter.Tab.dashboard)

            NavigationStack(path: $tabRouter.portfolioPath) {
                PortfolioView()
            }
            .tabItem {
                Label(TabRouter.Tab.portfolio.title, systemImage: TabRouter.Tab.portfolio.icon)
            }
            .tag(TabRouter.Tab.portfolio)

            NavigationStack(path: $tabRouter.settingsPath) {
                SettingsView()
            }
            .tabItem {
                Label(TabRouter.Tab.settings.title, systemImage: TabRouter.Tab.settings.icon)
            }
            .tag(TabRouter.Tab.settings)
        }
    }
}
