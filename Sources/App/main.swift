import AppKit
import Foundation

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem?

    func applicationDidFinishLaunching(_ notification: Notification) {
        setupStatusBar()
        print("ScreenShotX started in background agent mode (LSUIElement).")
    }

    private func setupStatusBar() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let button = statusItem?.button {
            button.title = "📸"
            button.toolTip = "ScreenShotX"
        }

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "ScreenShotX v0.1.0", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        
        let screenRecordItem = NSMenuItem(
            title: "Check Permissions...",
            action: #selector(checkPermissions),
            keyEquivalent: "p"
        )
        screenRecordItem.target = self
        menu.addItem(screenRecordItem)
        
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit ScreenShotX", action: #selector(quitApp), keyEquivalent: "q"))

        statusItem?.menu = menu
    }

    @objc private func checkPermissions() {
        let permManager = PermissionManager.shared
        print("Screen Recording Granted: \(permManager.hasScreenRecordingPermission)")
        print("Accessibility Granted: \(permManager.hasAccessibilityPermission)")
        
        if !permManager.hasScreenRecordingPermission {
            permManager.requestScreenRecordingPermission()
        }
        if !permManager.hasAccessibilityPermission {
            permManager.requestAccessibilityPermission()
        }
    }

    @objc private func quitApp() {
        NSApplication.shared.terminate(nil)
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory) // LSUIElement background menu bar agent
app.run()

