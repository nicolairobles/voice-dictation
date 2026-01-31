# Phase 0 Spike: Text Injection for macOS

Proves that system-wide text injection works on macOS before building the full voice dictation pipeline. Writes "Hello from dictation" to the clipboard and simulates Cmd+V so the text appears in the frontmost application.

## Prerequisites

- macOS 13+ (Ventura or later)
- Xcode Command Line Tools or full Xcode (for Swift build)

## How to Build (Swift)

```bash
cd voice-dictation-plan/plan-of-work/phase-0-spike
swiftc -o inject-text main.swift -framework ApplicationServices -framework AppKit -framework Foundation
```

**Note:** If you see a toolchain/SDK mismatch error (e.g., "this SDK is not supported by the compiler"), ensure Xcode and Command Line Tools versions match. Run `xcode-select -s /Applications/Xcode.app` if using full Xcode, or update Command Line Tools: `xcode-select --install`.

## How to Run

1. **Focus your target app** — Open TextEdit (or Notes, Slack, etc.), create a new document, and place the cursor where you want the text.
2. **Run the spike:**

   ```bash
   ./inject-text
   ```

3. **Expected result:** "Hello from dictation" appears at the cursor without manually pressing Cmd+V.

## Alternative: AppleScript (if Swift build fails)

An AppleScript version validates the same mechanism (clipboard + simulated paste):

```bash
osascript inject-text.applescript
```

**Important:** The AppleScript version requires **Accessibility** permission for the Terminal (or app running the script). Grant it in **System Settings → Privacy & Security → Accessibility**. The Swift version uses `CGEventPost` and typically does *not* require Accessibility for clipboard + simulated paste.

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Nothing happens | Ensure the target app (TextEdit, etc.) is the **frontmost** window and has focus. The cursor must be in an editable field. |
| Swift build fails with SDK/toolchain error | Update Xcode or Command Line Tools so versions match. Try `xcode-select -s /Applications/Xcode.app`. |
| "operation not permitted" | Ensure the binary is not sandboxed. For an app bundle, set `com.apple.security.app-sandbox` to `false` in entitlements. |
| AppleScript: "not allowed to send keystrokes" | Grant Accessibility permission to Terminal (or your terminal app) in System Settings → Privacy & Security → Accessibility. |

## What This Validates

macOS has no public API like Windows TSF for system-wide text injection. The approach is:

1. Write text to `NSPasteboard` (clipboard)
2. Simulate Cmd+V using `CGEvent` from CoreGraphics

This spike proves that sequence works before integrating with audio capture and ASR. The voice dictation app will use the same mechanism to inject transcribed text.
