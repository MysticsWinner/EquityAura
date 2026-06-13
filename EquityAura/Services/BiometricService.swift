import Foundation
import LocalAuthentication

enum BiometricType {
    case none
    case touchID
    case faceID
    case opticID

    var localizedName: String {
        switch self {
        case .none: return "None"
        case .touchID: return "Touch ID"
        case .faceID: return "Face ID"
        case .opticID: return "Optic ID"
        }
    }
}

enum BiometricError: LocalizedError {
    case notAvailable
    case notEnrolled
    case lockout
    case cancelled
    case failed(String)
    case passcodeNotSet

    var errorDescription: String? {
        switch self {
        case .notAvailable: return "Biometric authentication not available on this device"
        case .notEnrolled: return "No biometrics enrolled. Please set up Face ID or Touch ID in Settings"
        case .lockout: return "Biometrics locked out due to too many attempts"
        case .cancelled: return "Authentication was cancelled"
        case .failed(let reason): return reason
        case .passcodeNotSet: return "No passcode set on this device"
        }
    }
}

protocol BiometricServiceProtocol {
    var biometryType: BiometricType { get }
    var isAvailable: Bool { get }
    func authenticate(reason: String) async throws -> Bool
}

final class BiometricService: BiometricServiceProtocol {
    private let context = LAContext()

    var biometryType: BiometricType {
        switch context.biometryType {
        case .none: return .none
        case .touchID: return .touchID
        case .faceID: return .faceID
        case .opticID: return .opticID
        @unknown default: return .none
        }
    }

    var isAvailable: Bool {
        let context = LAContext()
        var error: NSError?
        return context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error)
    }

    func authenticate(reason: String = "Authenticate to access EquityAura") async throws -> Bool {
        let context = LAContext()
        var error: NSError?

        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) else {
            if let error = error {
                throw mapLAError(error.code)
            }
            throw BiometricError.notAvailable
        }

        do {
            let success = try await context.evaluatePolicy(
                .deviceOwnerAuthenticationWithBiometrics,
                localizedReason: reason
            )
            return success
        } catch {
            throw mapLAError((error as NSError).code)
        }
    }

    private func mapLAError(_ code: Int) -> BiometricError {
        switch code {
        case LAError.biometryNotAvailable.rawValue:
            return .notAvailable
        case LAError.biometryNotEnrolled.rawValue:
            return .notEnrolled
        case LAError.biometryLockout.rawValue:
            return .lockout
        case LAError.userCancel.rawValue, LAError.appCancel.rawValue, LAError.systemCancel.rawValue:
            return .cancelled
        case LAError.passcodeNotSet.rawValue:
            return .passcodeNotSet
        default:
            return .failed("Authentication failed (code: \(code))")
        }
    }
}
