import Foundation

public enum OSCTransportError: Error, Equatable, LocalizedError, CustomLocalizedStringResourceConvertible {
    case notRunning
    case missingDestination
    case invalidDestination
    case invalidPort

    public var errorDescription: String? {
        String(localized: localizedStringResource)
    }

    public var localizedStringResource: LocalizedStringResource {
        let catalog: LocalizedStringResource.BundleDescription = .atURL(Bundle.module.bundleURL)
        return switch self {
        case .notRunning:
            .init("error.transport.notRunning", defaultValue: "The OSC transport is stopped.", bundle: catalog)
        case .missingDestination:
            .init("error.transport.missingDestination", defaultValue: "No OSC destination was specified.", bundle: catalog)
        case .invalidDestination:
            .init("error.transport.invalidDestination", defaultValue: "The OSC destination requires a host and a port from \(String(UInt16.min + 1)) to \(String(UInt16.max)).", bundle: catalog)
        case .invalidPort:
            .init("error.transport.invalidPort", defaultValue: "The receive port must be between \(String(UInt16.min + 1)) and \(String(UInt16.max)).", bundle: catalog)
        }
    }
}
