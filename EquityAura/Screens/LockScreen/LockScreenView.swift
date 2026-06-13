import SwiftUI

struct LockScreenView: View {
    @StateObject private var viewModel: LockScreenViewModel

    init() {
        _viewModel = StateObject(wrappedValue: LockScreenViewModel(appRouter: AppDependencies.shared.appRouter))
    }

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "lock.shield.fill")
                .font(.system(size: 64))
                .foregroundStyle(.tint)

            Text("EquityAura")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Authenticate to access your portfolio")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if let error = viewModel.errorMessage {
                Text(error)
                    .font(.caption)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
            }

            Spacer()

            Button {
                Task { await viewModel.authenticate() }
            } label: {
                HStack {
                    if viewModel.isAuthenticating {
                        ProgressView()
                            .tint(.white)
                    }
                    Text("Sign in with \(viewModel.biometricTypeName)")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(viewModel.isAuthenticating ? Color.gray : Color.accentColor)
                .foregroundColor(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .disabled(viewModel.isAuthenticating)
            .padding(.horizontal, 32)
        }
        .padding(.vertical, 64)
        .task { await viewModel.authenticate() }
    }
}
