# ACT FFXIV Mini Cactpot Solver 🎰

A compact, **offline Mini Cactpot solver** for *Final Fantasy XIV*, designed to display inside **ACT OverlayPlugin**. No XIVLauncher, Dalamud, network connection or game-memory access required.

> **Version:** 1.5 · **Language:** German UI · **License:** MIT  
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

## Tastatureingabe ohne Zusatzprogramme (v1.5)

Klicke ein Feld auf dem Solver an und tippe die Zahl über die Tastatur ein. Verwende dafür das sichtbare Eingabefeld **Tastatur-Eingabe**; nach einer Zahl versucht der Solver, dieses Eingabefeld wieder zu fokussieren. Die Tasten der normalen Zahlenreihe und des Nummernblocks werden unterstützt, **wenn das ACT-Overlay den Tastaturfokus erhält**.

**Wichtig:** Das Overlay muss dazu den Tastaturfokus von Windows erhalten können. In ACT die Option **Don't accept focus for this overlay** (falls vorhanden) deaktivieren und **Clickthrough** ausschalten. Wenn das Overlay trotzdem nicht fokussierbar ist, verhindert dies ACT/Windows; die HTML-Datei kann das nicht erzwingen. In diesem Fall funktioniert die Zahleneingabe weiterhin über die anklickbaren Ziffern-Schaltflächen.

Die frühere globale AutoHotkey/PowerShell-Hotkey-Lösung (v1.4) wurde in v1.5 vollständig entfernt. Kein weiteres Programm erforderlich. Ohne Zusatzprogramme kann der Solver allerdings **keine Tastatureingaben empfangen, während FF14 den Fokus hat**.

### English

Click a solver tile and type the revealed number. A visible **Tastatur-Eingabe** field accepts number keys while the overlay has keyboard focus. ACT/Windows must permit the overlay to receive focus: disable **Clickthrough** and **Don't accept focus for this overlay** (if present). The original mouse-based number buttons still work. No additional application is needed.

## Development

There is no build process, package manager or external runtime dependency: the HTML file includes the layout, styles and JavaScript. You can also open it in a browser to test the UI.

To contribute, open an issue or pull request. See [CHANGELOG.md](CHANGELOG.md) for version history.

## License

MIT — see [LICENSE](LICENSE).
