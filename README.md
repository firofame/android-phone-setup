# Android phone setup

Scripts for a Vivo Android phone running Termux with a Debian container (proot-distro), Claude Code remote control and ADB over wireless debugging.

Rebuilding on a new phone: see [SETUP.md](SETUP.md).

Current state, gotchas and open items: see [HANDOVER.md](HANDOVER.md).

## Layout

| Path | Where it lives on the phone | What it does |
|---|---|---|
| `termux-boot/start-claude.sh` | `~/.termux/boot/` in Termux | Runs at startup via Termux:Boot: takes a wake lock, waits for Wi-Fi, starts the T3 Code server (`t3 serve --no-lan`) and Claude remote control in Debian. Logs to `~/claude-boot.log`. |
| `bin/claude-rc.exp` | `/root/bin/` in Debian | Starts `claude remote-control --permission-mode bypassPermissions` with `IS_SANDBOX=1` and answers the "Trust this folder?" prompt (never saved for the home folder). Needs `expect`. |
| `phone-debloat/removed.txt` | `/root/phone-debloat/` | Packages removed for the current user. |
| `phone-debloat/restore.sh` | | Reinstalls everything in `removed.txt`. |
| `phone-debloat/ui.sh` | | Dumps on-screen text with bounds via `uiautomator`. |
| `phone-debloat/gtype.sh`, `gsend.sh` | | Open a Gemini scheduled task's chat and type a message. |

## Startup setup

1. Install Termux:Boot from F-Droid (same source as Termux) and open it once.
2. Copy `termux-boot/start-claude.sh` to `~/.termux/boot/` and `chmod +x` it.
3. In Debian: `apt install expect`, copy `bin/claude-rc.exp` to `/root/bin/`, `chmod +x` it.
4. Exempt Termux and Termux:Boot from battery optimization.
5. Vivo: Settings → Apps → Autostart → enable Termux and Termux:Boot.

Wireless debugging turns off after every restart; turn it on again and `adb connect localhost:<port>`.

## Gemini scheduled tasks

Create audio (TTS) schedules from a new conversation in **Task** mode (header shows Gemini Helium). Schedules created in Chat mode run on Gemini Auto, which cannot generate audio or read PDFs, and editing them from Task mode does not change that. Test with long-press → Run now.

The instructions (plans) of the active schedules are in `gemini/`:

- `gemini/quran-ruku.md`: next Quran ruku, Malayalam audio
- `gemini/fazail-e-amaal.md`: Fazail-e-Amaal, round robin through 6 books
- `gemini/fazaaile-sadaqaat.md`: Fazaail-e-Sadaqaat, round robin through 7 chapters
