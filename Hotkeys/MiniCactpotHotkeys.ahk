#Requires AutoHotkey v2.0
#SingleInstance Force
; Mini Cactpot v1.4 – scoped hotkeys for FFXIV (no game injection).
; Requires AutoHotkey v2 and MiniCactpotBridge.ps1 in the same folder.
Persistent
Enabled := true
bridgePath := A_ScriptDir "\MiniCactpotBridge.ps1"
if !FileExist(bridgePath) {
    MsgBox "MiniCactpotBridge.ps1 fehlt im Ordner des Hotkey-Skripts."
    ExitApp()
}
if !BridgeRequest("/health") {
    Run('powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "' bridgePath '"', A_ScriptDir, "Hide")
    Sleep(700)
}
if !BridgeRequest("/health") {
    MsgBox "Hotkey-Brücke nicht erreichbar (127.0.0.1:18764). Prüfe PowerShell und die Firewall."
    ExitApp()
}
OnExit(ShutdownBridge)
TrayTip("Mini-Glückskaktor", "Hotkeys aktiv. Strg+Alt+K schaltet sie ein/aus.", 2)

GameActive() {
    return !!(WinActive("ahk_exe ffxiv_dx11.exe") || WinActive("ahk_exe ffxiv.exe"))
}
BridgeRequest(path) {
    try {
        http := ComObject("WinHttp.WinHttpRequest.5.1")
        http.SetTimeouts(200, 200, 300, 300)
        http.Open("GET", "http://127.0.0.1:18764" path, false)
        http.Send()
        return http.Status = 200
    } catch {
        return false
    }
}
QueueCommand(cmd, value := 0) {
    BridgeRequest("/send?cmd=" cmd "&value=" value)
}
ToggleHotkeys() {
    global Enabled
    Enabled := !Enabled
    TrayTip("Mini-Glückskaktor", Enabled ? "Hotkeys aktiviert" : "Hotkeys deaktiviert", 2)
}
ShutdownBridge(reason, code) {
    BridgeRequest("/quit")
}

#HotIf GameActive()
^!k::ToggleHotkeys()
#HotIf GameActive() && Enabled
Numpad1::QueueCommand("digit", 1)
Numpad2::QueueCommand("digit", 2)
Numpad3::QueueCommand("digit", 3)
Numpad4::QueueCommand("digit", 4)
Numpad5::QueueCommand("digit", 5)
Numpad6::QueueCommand("digit", 6)
Numpad7::QueueCommand("digit", 7)
Numpad8::QueueCommand("digit", 8)
Numpad9::QueueCommand("digit", 9)
!1::QueueCommand("digit", 1)
!2::QueueCommand("digit", 2)
!3::QueueCommand("digit", 3)
!4::QueueCommand("digit", 4)
!5::QueueCommand("digit", 5)
!6::QueueCommand("digit", 6)
!7::QueueCommand("digit", 7)
!8::QueueCommand("digit", 8)
!9::QueueCommand("digit", 9)
!0::QueueCommand("reset")
!z::QueueCommand("undo")
!m::QueueCommand("minimize")
#HotIf
