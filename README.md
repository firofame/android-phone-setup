# Android phone setup

Scripts for a Vivo Android phone running Termux with a Debian container (proot-distro), Claude Code remote control and ADB over wireless debugging.

- [SETUP.md](SETUP.md): rebuild the setup on a phone, step by step, plus troubleshooting.
- [HANDOVER.md](HANDOVER.md): current state and open items. Read this first when picking up the work.

## Layout

| Path | Where it lives on the phone | What it does |
|---|---|---|
| `termux-boot/start-claude.sh` | `~/.termux/boot/` in Termux | Runs at startup via Termux:Boot: takes a wake lock, waits for Wi-Fi, starts the T3 Code server (`t3 serve --no-lan`) and Claude remote control in Debian. Logs to `~/claude-boot.log`. |
| `bin/claude-rc.exp` | `/root/bin/` in Debian | Starts `claude remote-control --permission-mode bypassPermissions` with `IS_SANDBOX=1` and answers the "Trust this folder?" prompt (never saved for the home folder). Needs `expect`. |
| `phone-debloat/removed.txt` | `/root/phone-debloat/` | Packages removed for the current user. |
| `phone-debloat/restore.sh` | | Reinstalls everything in `removed.txt`. |
| `phone-debloat/ui.sh` | | Dumps on-screen text with bounds via `uiautomator`. |
| `phone-debloat/gtype.sh`, `gsend.sh` | | Open a Gemini scheduled task's chat and type a message. |
| `gemini/*.md` | Google account (not the phone) | Plans of the active Gemini audio schedules: Quran ruku, Fazail-e-Amaal (6 books), Fazaail-e-Sadaqaat (7 chapters), Sirat Ibn Hisham, Friday khutbahs of Makkah and Madinah (weekly). `malfoozat-maulana-ilyas.md` is kept though its schedule was deleted on 25 Dec 2026. Also `youtube-malayalam-audio.md`, a template for turning one YouTube talk into Malayalam audio. |
| `claude-memory/` | `/root/.claude/projects/-root/memory/` | Copy of Claude's memory notes for this setup. |

The repo holds copies, not links. After changing a live file on the phone, copy it here and push.
