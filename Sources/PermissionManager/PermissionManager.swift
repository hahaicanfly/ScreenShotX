import Foundation
import AVFoundation
import Cocoa
import CoreGraphics
import ApplicationServices

/// System permissions manager for ScreenShotX (macOS Ventura 13+)
public final class PermissionManager {
    public static let shared = PermissionManager()
    
    private init() {}
    
    // MARK: - Screen Recording Permission
    
    /// Check whether Screen Recording permission is granted
    public var hasScreenRecordingPermission: Bool {
        return CGPreflightScreenCaptureAccess()
    }
    
    /// Request Screen Recording permission prompt
    public func requestScreenRecordingPermission() {
        _ = CGRequestScreenCaptureAccess()
    }
    
    // MARK: - Accessibility Permission
    
    /// Check whether Accessibility permission is granted (for global hotkeys & window detection)
    public var hasAccessibilityPermission: Bool {
        return AXIsProcessTrusted()
    }
    
    /// Request Accessibility permission prompt
    public func requestAccessibilityPermission() {
        let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
        _ = AXIsProcessTrustedWithOptions(options)
    }
    
    // MARK: - Input Monitoring Permission
    
    /// Check whether Input Monitoring permission is active for CGEventTap
    public var hasInputMonitoringPermission: Bool {
        let eventMask = (1 << CGEventType.keyDown.rawValue)
        guard let eventTap = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .defaultTap,
            eventsOfInterest: CGEventMask(eventMask),
            callback: { _, _, event, _ in Unmanaged.passUnretained(event) },
            userInfo: nil
        ) else {
            return false
        }
        CFMachPortInvalidate(eventTap)
        return true
    }


    
    // MARK: - Microphone Permission
    
    /// Check Microphone authorization status
    public var microphoneStatus: AVAuthorizationStatus {
        return AVCaptureDevice.authorizationStatus(for: .audio)
    }
    
    /// Request Microphone permission
    public func requestMicrophonePermission(completion: @escaping (Bool) -> Void) {
        AVCaptureDevice.requestAccess(for: .audio) { granted in
            DispatchQueue.main.async {
                completion(granted)
            }
        }
    }
    
    // MARK: - Camera Permission
    
    /// Check Camera authorization status
    public var cameraStatus: AVAuthorizationStatus {
        return AVCaptureDevice.authorizationStatus(for: .video)
    }
    
    /// Request Camera permission
    public func requestCameraPermission(completion: @escaping (Bool) -> Void) {
        AVCaptureDevice.requestAccess(for: .video) { granted in
            DispatchQueue.main.async {
                completion(granted)
            }
        }
    }
    
    // MARK: - Open System Settings Helpers
    
    public func openSystemSettings(for permission: PermissionType) {
        let urlString: String
        switch permission {
        case .screenRecording:
            urlString = "x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture"
        case .accessibility:
            urlString = "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"
        case .inputMonitoring:
            urlString = "x-apple.systempreferences:com.apple.preference.security?Privacy_ListenEvent"
        case .microphone:
            urlString = "x-apple.systempreferences:com.apple.preference.security?Privacy_Microphone"
        case .camera:
            urlString = "x-apple.systempreferences:com.apple.preference.security?Privacy_Camera"
        }
        
        if let url = URL(string: urlString) {
            NSWorkspace.shared.open(url)
        }
    }
    
    public enum PermissionType {
        case screenRecording
        case accessibility
        case inputMonitoring
        case microphone
        case camera
    }
}
