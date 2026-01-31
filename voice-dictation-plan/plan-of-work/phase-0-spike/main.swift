#!/usr/bin/env swift

import Foundation
import AppKit
import ApplicationServices

// Key codes from Carbon
let kVK_Command: CGKeyCode = 0x37
let kVK_ANSI_V: CGKeyCode = 0x09

// 1. Write text to clipboard
let pasteboard = NSPasteboard.general
pasteboard.clearContents()
pasteboard.setString("Hello from dictation", forType: .string)

// 2. Create event source
guard let source = CGEventSource(stateID: .combinedSessionState) else {
    fputs("Failed to create CGEventSource\n", stderr)
    exit(1)
}

// 3. Create and post keyboard events: Cmd down, V down, V up, Cmd up
func postWithDelay(_ event: CGEvent?) {
    guard let event = event else {
        fputs("Failed to create CGEvent\n", stderr)
        exit(1)
    }
    CGEventPost(tap: .cghidEventTap, event: event)
    usleep(50000)  // 50ms delay for reliability
}

let cmdDown = CGEvent(keyboardEventSource: source, virtualKey: kVK_Command, keyDown: true)
let cmdUp = CGEvent(keyboardEventSource: source, virtualKey: kVK_Command, keyDown: false)
let vDown = CGEvent(keyboardEventSource: source, virtualKey: kVK_ANSI_V, keyDown: true)
let vUp = CGEvent(keyboardEventSource: source, virtualKey: kVK_ANSI_V, keyDown: false)

// Set Command modifier on V key event so paste is Cmd+V
vDown?.flags = .maskCommand

postWithDelay(cmdDown)
postWithDelay(vDown)
postWithDelay(vUp)
postWithDelay(cmdUp)
