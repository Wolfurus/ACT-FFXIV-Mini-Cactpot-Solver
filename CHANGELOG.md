# Changelog

All notable changes are documented here. Versions 1.0–1.3 were developed and manually tried with ACT before this repository was published.

## [1.5] — 2026-12-11
- Removed the AutoHotkey/PowerShell global hotkey helper and bridge.
- Added a visible single-number keyboard input with focus restoration after field selection and entry.
- Kept mouse input and other functions unchanged.
- Keyboard input still requires ACT overlay focus; global shortcuts are no longer supported.

## [1.4] — 2026-12-11
- Added optional global keyboard hotkeys via AutoHotkey v2 and localhost-only PowerShell bridge.
- Added NumPad 1–9 and Alt+1–9 input while FFXIV is focused.
- Added Alt+0 Reset, Alt+Z Undo, Alt+M Minimize, Ctrl+Alt+K hotkey toggle.
- Added live bridge connection status in the overlay; retained existing mouse workflow.

## [1.3] — 2026-12-09
- Fixed ACT freeze on attempted close by removing blocked `window.close()` calls.
- `✕` now hides the UI only; **Reload Overlay** restores it.
- `_` minimizes and presents a restore control.

## [1.2] — 2026-12-09
- Moved Reset below the numeric keypad.
- Added separate minimize and close buttons.
- **Known issue (superseded in 1.3):** attempting to close the ACT browser window could be blocked and freeze the overlay.

## [1.1] — 2026-12-09
- Added initial close/collapse control.

## [1.0] — 2026-12-09
- Initial local HTML solver.
- Expected-value recommendations, payout lines, Reset, Undo, Clear, keyboard input.
