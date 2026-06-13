import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel: SettingsViewModel

    init() {
        _viewModel = StateObject(wrappedValue: SettingsViewModel(appRouter: AppDependencies.shared.appRouter))
    }

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "gearshape.fill")
                .font(.system(size: 48))
                .foregroundStyle(.tint)

            Text("Settings")
                .font(.title)
                .fontWeight(.semibold)

            List {
                Section("Security") {
                    Button(role: .destructive) {
                        viewModel.lockApp()
                    } label: {
                        Label("Lock App", systemImage: "lock.fill")
                    }
                }

                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .navigationTitle("Settings")
    }
}
