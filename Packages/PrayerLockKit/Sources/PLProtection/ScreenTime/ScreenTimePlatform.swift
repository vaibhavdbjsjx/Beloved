import Foundation
import PLCore

// Version 1.0 ships without app blocking. This stand-in keeps the engine compiling but links no
// Screen Time framework (no FamilyControls, ManagedSettings or DeviceActivity). The full
// implementation is on `main` (tag `full-with-screentime`) and returns in a later update.

/// The engine used by the app.
public typealias ScreenTimeProtectionController = ProtectionEngine<ScreenTimePlatform>

/// An empty choice of apps: this version cannot pause any.
public struct ScreenTimeSelection: ProtectionSelection {
    public init() {}
    public var applicationCount: Int { 0 }
    public var categoryCount: Int { 0 }
    public var webDomainCount: Int { 0 }
}

/// A platform that does nothing and never has permission to.
public struct ScreenTimePlatform: ProtectionPlatform {
    public typealias Selection = ScreenTimeSelection

    public let appGroupIdentifier: String?

    public init(appGroupIdentifier: String?) {
        self.appGroupIdentifier = appGroupIdentifier
    }

    public var authorization: ScreenTimeAuthorization { .notDetermined }
    public func requestAuthorization() async throws {}
    public func applyShields(_ selection: ScreenTimeSelection) {}
    public func clearShields() {}
    public func scheduleRelock(_ plan: UnlockPlan, grantID: UUID, selection: ScreenTimeSelection, calendar: Calendar) throws {}
    public func ensureDailyGuard() throws {}
    public func stopAllMonitoring() {}
    public func refreshExpiredTokens(in selection: inout ScreenTimeSelection) throws -> TokenRefreshOutcome { .unsupported }

    public func diagnostics() -> PlatformDiagnostics {
        PlatformDiagnostics(
            monitoredActivities: [], shieldedApplications: 0, shieldedWebDomains: 0,
            categoryShieldActive: false, appGroupAvailable: false
        )
    }
}
