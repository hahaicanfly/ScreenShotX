import XCTest
@testable import ScreenShotX

final class PermissionManagerTests: XCTestCase {
    func testPermissionManagerSingleton() {
        let manager1 = PermissionManager.shared
        let manager2 = PermissionManager.shared
        XCTAssertTrue(manager1 === manager2, "PermissionManager should be a singleton instance.")
    }

    func testPermissionStatusPropertiesNonCrashing() {
        let manager = PermissionManager.shared
        _ = manager.hasScreenRecordingPermission
        _ = manager.hasAccessibilityPermission
        _ = manager.hasInputMonitoringPermission
        _ = manager.microphoneStatus
        _ = manager.cameraStatus
        XCTAssertTrue(true, "Permission status queries executed without runtime crashes.")
    }
}
