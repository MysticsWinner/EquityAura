import SwiftUI

@main
struct EquityAuraApp: App {
    @StateObject private var deps = AppDependencies.shared

    var body: some Scene {
        WindowGroup {
            ZStack {
                if deps.appRouter.showLockScreen {
                    LockScreenView()
                        .transition(.opacity)
                } else {
                    ContentView()
                        .transition(.opacity)
                }
            }
            .animation(.easeInOut(duration: 0.3), value: deps.appRouter.showLockScreen)
            .environmentObject(deps.appRouter)
            .environmentObject(deps.tabRouter)
        }
    }
}
