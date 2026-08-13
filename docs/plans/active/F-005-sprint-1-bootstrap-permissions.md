# ExecPlan: F-005 — Sprint 1 Project Bootstrap & PermissionManager

| Field | Value |
|------|-----|
| Status | review |
| Owner Agent | dev / code-reviewer |
| Branch | feat/sprint-1-bootstrap-permissions |
| Created | 2026-08-13 |
| Last Updated | 2026-08-13 |
| Linked PR | #5 |

## 1. Goal
Initialize ScreenShotX macOS Swift Package project structure (`Package.swift`, `Sources/App`, `Sources/PermissionManager`), configure LSUIElement background agent mode, and implement `PermissionManager` for system access requests (Screen Recording, Accessibility, Input Monitoring, Microphone, Camera).
Non-Goals / Out of Scope: Full screen capture UI, QuickAccessOverlay rendering, or video encoding pipeline (deferred to Sprint 2+).
Clarify-first: skipped: user explicitly requested Sprint 1 project bootstrap and PermissionManager implementation.
Scope Baseline: target user=macOS desktop user / success metric=executable Swift Package building without error and PermissionManager compiling with native macOS authorization APIs / trigger condition=Sprint 1 launch / confirmation source=user prompt 2026-08-13.

## 2. Context
References `TECHNICAL-REFERENCE.md §3` & `§4` (`PermissionManager` & `App/` module structure) and `macOS_ScreenCapture_App_Spec.md §0.2`.

## 3. Constraints
- MUST comply with `INV-GIT-001` (confirm branch) and `INV-GIT-002` (do not commit directly to master/main).
- App Sandbox MUST NOT be enabled (`com.apple.security.app-sandbox = false`) per `TECHNICAL-REFERENCE.md §7`.
- Targets macOS 13+ (Ventura).

## 4. Step-by-step Plan
1. [x] Create ExecPlan `F-005-sprint-1-bootstrap-permissions.md` and set up branch `feat/sprint-1-bootstrap-permissions`.
2. [x] Initialize SPM `Package.swift` and folder hierarchy (`Sources/App`, `Sources/PermissionManager`, `Sources/CaptureEngine`, `Sources/AnnotationEngine`, `Sources/QuickAccessOverlay`, `Sources/RecordingEngine`, `Sources/ExportEngine`, `Sources/HotkeyManager`, `Sources/Preferences`).
3. [x] Implement `PermissionManager.swift` covering Screen Recording (`CGRequestScreenCaptureAccess`), Accessibility (`AXIsProcessTrusted`), Input Monitoring (`CGEventTap` check), Microphone, and Camera (`AVCaptureDevice`).
4. [x] Implement `App/` entry point with `LSUIElement` / `NSApplicationDelegate` menu bar status item.
5. [x] Run `swift build` and `swift test` to verify zero compiler errors.
6. [x] Update `state/feature-list.json` and progress log.

## 5. Verification Strategy
```acceptance
build: swift build
test: swift test
```
- Manual: Run `swift build` to ensure all Swift modules compile cleanly on macOS 13+.

## 6. Progress Log
- [2026-08-13 11:45] pm Created ExecPlan F-005 for Sprint 1 initialization & PermissionManager.
- [2026-08-13 13:35] dev Implemented Package.swift, Sources/App/main.swift, Sources/PermissionManager/PermissionManager.swift and XCTest suite. Verified with swift build & swift test (0 failures).

## 7. Decision Log
- DEC-1: Used Swift Package Manager (SPM) executable target structure for macOS native application.
- DEC-2: Used modern Swift CGEvent.tapCreate API for Input Monitoring permission preflighting.

## 8. Open Questions
none

## 9. Handoff Manifest
- Next agent: code-reviewer
- Required reading before resuming: `docs/plans/active/F-005-sprint-1-bootstrap-permissions.md`
- Current state marker: [HANDOFF: code-reviewer]

