#!/usr/bin/env osascript
-- Phase 0 spike: Text injection via clipboard + Cmd+V simulation
-- Validates the same mechanism as the Swift version (NSPasteboard + CGEvent)
-- Use this if Swift toolchain has SDK/toolchain mismatch issues

set the clipboard to "Hello from dictation"
delay 0.05
tell application "System Events" to keystroke "v" using command down
