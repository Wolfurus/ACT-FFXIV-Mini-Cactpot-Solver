# ACT FFXIV Mini Cactpot Solver 🎰

A compact, **offline Mini Cactpot solver** for *Final Fantasy XIV*, designed to display inside **ACT OverlayPlugin**. No XIVLauncher, Dalamud, network connection or game-memory access required.

> **Version:** 1.4 · **Language:** German UI · **License:** MIT  
> **Disclaimer:** Unofficial fan-made utility. Not affiliated with or endorsed by Square Enix. Use third-party tools at your own discretion and in accordance with the game's terms.

## Features

- Suggests the next tile(s) to uncover based on **expected MGP**.
- Highlights recommended tiles in green.
- Shows the optimal payout line(s) after four numbers are known.
- Displays expected payout per line.
- Manual number entry (1–9), Undo, Clear tile, Reset.
- Compact dark overlay (max. 350 px).
- **Minimize (`_`)** into a small restore button.
- **Close (`✕`)** hides the entire interface safely; use **Reload Overlay** in ACT to show it again.
- Single standalone HTML file. Works offline.

## Quick install (ACT)

1. Download [Mini-Glueckskaktor.html](Mini-Glueckskaktor.html).
2. Save it at e.g. `C:\ACT\Overlays\Mini-Glueckskaktor.html` (create the folder if needed).
3. Open ACT → **Plugins → OverlayPlugin.dll** → **New**.
4. Choose **Custom**, type **MiniParse**, and give it a name such as `Mini-Glückskaktor`.
5. Enter the local URL: `file:///C:/ACT/Overlays/Mini-Glueckskaktor.html` (adapt to your actual path).
6. Disable **Clickthrough** and **Lock overlay** initially so that you can interact with it.
7. For best overlay visibility, run FFXIV in **borderless windowed mode**.

OverlayPlugin may use slightly different labels depending on its version. To update the solver, replace the local HTML file and select **Reload Overlay** in ACT.

## How to use

1. At the Mini Cactpot board, click the initially revealed tile's position in the solver and choose its number.
2. Follow the **green** recommendation for the next tile, then enter the revealed number. Repeat until four numbers are visible in total.
3. Choose the recommended line shown in the status area. Expand **Gewinnreihen / Erwartungswerte** to compare all eight lines.
4. Press **Reset** for the next ticket.

**Colors:** Green = statistically best choice; gold outline = selected tile. Multiple green tiles or lines indicate ties. The solver maximizes *expected* MGP, not a guaranteed prize.

### Buttons

| Button | Action |
| --- | --- |
| `_` | Minimize and keep a restore button. Entries are preserved. |
| `✕` | Hide the interface. ACT still owns the overlay window; **Reload Overlay** to reopen. |
| Reset | Start a new ticket. |
| Rückgängig | Undo the previous change. |
| Feld löschen | Clear the selected tile. |

**Important:** Browsers/ACT overlays often block `window.close()`. This tool deliberately does **not** call it. The `✕` button hides content; it does not destroy ACT's overlay window or guarantee that the transparent area stops receiving mouse input.

## Deutsch 🇩🇪

Ein **offlinefähiger Mini-Glückskaktor-Solver** für Final Fantasy XIV im ACT OverlayPlugin. Kein XIVLauncher und kein Dalamud erforderlich.

### Installation

1. [Mini-Glueckskaktor.html](Mini-Glueckskaktor.html) herunterladen.
2. Unter `C:\ACT\Overlays\Mini-Glueckskaktor.html` speichern.
3. In ACT **Plugins → OverlayPlugin.dll → New** öffnen.
4. **Custom** / **MiniParse** wählen und die URL `file:///C:/ACT/Overlays/Mini-Glueckskaktor.html` eintragen.
5. **Clickthrough** und **Lock overlay** zum Bedienen zunächst ausschalten.
6. FF14 möglichst im **randlosen Fenstermodus** spielen.

### Bedienung

1. Bereits sichtbares Feld anklicken und Zahl eingeben.
2. Grünes Feld im Spiel aufdecken und den Wert eintragen. Wiederholen, bis vier Zahlen bekannt sind.
3. Die angezeigte beste Reihe auswählen. Unter **Gewinnreihen / Erwartungswerte** stehen alle acht Reihen.
4. Mit **Reset** ein neues Los beginnen.

**`_` minimiert** und zeigt eine Schaltfläche zum Wiederöffnen. **`✕` blendet alles aus**, ohne das Overlayfenster technisch zu schließen. Zum Wiederöffnen in ACT **Reload Overlay** wählen. Das Overlay kann im unsichtbaren Zustand weiterhin Klicks abfangen; bei Bedarf in ACT deaktivieren.

Die Berechnung optimiert den **erwarteten MGP-Gewinn**; ein bestimmter Gewinn ist nicht garantiert.

## Global keyboard shortcuts (v1.4, optional)

You can enter numbers **while FFXIV has keyboard focus** using the included Windows hotkey helper. This is separate from the HTML overlay: an HTML page on its own cannot read keystrokes while another window is active.

### Setup on Windows

1. Install **[AutoHotkey v2](https://www.autohotkey.com/)** (v1 is not supported).
2. Download this repository via **Code → Download ZIP** and extract it, e.g. to `C:\ACT\Overlays\Cactpot\`.
3. Configure ACT OverlayPlugin to load the **updated** `Mini-Glueckskaktor.html` from that folder; reload the overlay.
4. Keep `Hotkeys\MiniCactpotHotkeys.ahk` **and** `Hotkeys\MiniCactpotBridge.ps1` in the same `Hotkeys` folder.
5. Double-click `Hotkeys\MiniCactpotHotkeys.ahk`. It starts the local PowerShell bridge in the background. No admin permissions needed.
6. In the overlay, the footer should display **Hotkeys: verbunden**. Open FFXIV in the foreground and try a shortcut.

The helper uses **only** `127.0.0.1:18764`; it does not connect to the internet, inspect FFXIV memory, or inject into the game process. Windows firewall/security software may need to allow the local connection. **The keyboard helper must be running for the shortcuts to work.**

| Shortcut (FFXIV active) | Effect |
| --- | --- |
| **NumPad 1–9** (NumLock on) | Enter a number |
| **Alt+1–9** (top row) | Enter a number |
| **Alt+0** | Reset |
| **Alt+Z** | Undo |
| **Alt+M** | Minimize / restore (not after full close) |
| **Ctrl+Alt+K** | Enable / disable solver hotkeys |

NumPad and Alt+number work **at the same time**. When the game isn't the active window, these hotkeys do nothing and do not intercept typing. When hotkeys are enabled *and FFXIV is active*, they replace the corresponding game's keybinds. Disable them with **Ctrl+Alt+K** when needed. The mouse UI still works unchanged.

Hotkeys modify only the **currently selected tile**. The first revealed tile must still be selected in the overlay with the mouse (or you can use the initially selected top-left tile when applicable); subsequent recommended tiles are selected automatically. This keyboard feature does not read the game board.

### Troubleshooting

- If the overlay says **Hotkeys: nicht verbunden**, ensure `.ahk` and `.ps1` are in the same folder and run the `.ahk` file. Check whether port 18764 is used by another program.
- If the overlay has no new status text, you are still loading an older HTML file. Replace it and use **Reload Overlay**.
- If the hotkeys do nothing, make sure FFXIV is the active window, **NumLock** is enabled for NumPad, and press **Ctrl+Alt+K** to re-enable them if needed.
- If the helper cannot read keys while FFXIV runs as administrator, launch AutoHotkey with matching permissions *only if necessary*. Generally run both without elevation.
- To stop the helper, right-click its green AutoHotkey tray icon and choose **Exit**.
- If an antivirus blocks the PowerShell helper, do not disable your security protection globally. You can continue using the HTML solver with the mouse or normal focused typing.
- **Close (`✕`)** intentionally hides the whole UI; to use it again, click **Reload Overlay** in ACT. Hotkeys won't unhide a fully closed UI.

### Deutsch: Globale Tastatureingabe

**Voraussetzung:** AutoHotkey **v2** installieren, das GitHub-Repository als ZIP herunterladen und entpacken. In ACT die neue `Mini-Glueckskaktor.html` laden; `Hotkeys\MiniCactpotHotkeys.ahk` starten. Die PowerShell-Datei muss daneben liegen.

- **NumPad 1–9** oder **Alt+1–9:** Zahl eingeben, auch wenn FF14 den Fokus hat.
- **Alt+0:** Reset, **Alt+Z:** Rückgängig, **Alt+M:** minimieren/wiederherstellen.
- **Strg+Alt+K:** Hotkeys aktivieren/deaktivieren.
- Die Tastenkombinationen gelten nur, wenn FF14 im Vordergrund ist. Solange sie aktiv sind, können sie mit FF14-Tastenbelegungen kollidieren.
- Im Overlay zeigt **Hotkeys: verbunden** eine funktionierende lokale Verbindung an. Es gibt keine automatische Spielerkennung oder Bilderkennung.

**Hinweis:** Das zuerst sichtbare Feld musst du weiterhin per Maus im Overlay auswählen, sofern es nicht links oben liegt. Die späteren empfohlenen Felder werden automatisch ausgewählt.

## Development

There is no build process, package manager or external runtime dependency: the HTML file includes the layout, styles and JavaScript. You can also open it in a browser to test the UI.

To contribute, open an issue or pull request. See [CHANGELOG.md](CHANGELOG.md) for version history.

## License

MIT — see [LICENSE](LICENSE).
