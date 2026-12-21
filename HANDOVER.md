# Phone setup handover

As of 21 Dec 2026. Covers only what the code doesn't tell you.

## Setup and where things live

An Android phone runs Claude Code remote control and the T3 Code server unattended, so both can be driven from other devices. The stack is Termux, then proot-distro Debian (running as root), with the Termux:Boot app starting everything at power-on.

| What | Where |
| --- | --- |
| Source of truth for scripts and notes | GitHub `firofame/android-phone-setup`, cloned at `/root/android-phone-setup` |
| Live boot script | `~/.termux/boot/start-claude.sh` in Termux, which is `/data/data/com.termux/files/home/.termux/boot/` from Debian |
| Live Claude starter | `/root/bin/claude-rc.exp` in Debian |
| Boot log | `~/claude-boot.log` in the Termux home |
| T3 server log | `/root/.t3/serve.log` in Debian |
| Claude memory | `/root/.claude/projects/-root/memory/`, mirrored in the repo's `claude-memory/` |

The repo holds copies, not links. After changing a live file, copy it into the repo and push, or the two drift apart.

## Current state

Both services are running, but neither was started by the boot script today. The boot fixes are pushed but have not been through a real reboot.

| Date (IST) | Event |
| --- | --- |
| 21 Dec, ~06:55 | Boot fixes pushed to `main` as commit `8ba2842` |
| 21 Dec, 06:46 | T3 server restarted by hand with `IS_SANDBOX=1`; tunnel reachable again at 06:49 |
| 21 Dec, morning | Claude remote control started by hand by the user, in the foreground of a Termux tab |
| 21 Dec, 05:14 | Boot ran. Claude remote control failed (`claude` not on PATH). T3 started, but every agent turn failed (root without `IS_SANDBOX=1`) |

The hand-started remote control lives in that Termux tab. Closing the tab, or Android killing Termux, stops it until the next boot.

## Gotchas

Most failures so far come from the boot environment differing from an interactive shell.

- **No login shell at boot.** `proot-distro login debian -- <cmd>` skips `.bashrc`, so `~/.local/bin` is not on PATH. Use full paths in anything the boot script starts.
- **Root needs `IS_SANDBOX=1`.** Debian runs as root, and Claude refuses bypass-permissions mode as root without it. This applies to T3 too, because T3 launches Claude itself.
- **Folder trust is never saved for `/root`.** It is the home folder, so remote control asks every start; the expect script answers it.
- **T3 tunnel needs about two minutes.** `serve.log` prints "NOT reachable" first, then "reachable". Don't restart T3 over that message alone.
- **Harmless log noise.** Repeated `systemd-inhibit ENOENT` warnings in `serve.log` come from proot having no systemd.
- **Clocks.** The phone is on IST and Debian logs in UTC. `ps` shows process start years as 2023; ignore it.
- **Gemini scheduled tasks** must be created fresh in Task mode; schedules made from a chat cannot do audio.

## Open items

The main unknown is whether a cold boot now brings both services up on its own.

- [ ] Reboot the phone and confirm both services come up: `claude-boot.log` shows remote control past the trust prompt, and `serve.log` shows T3 reachable with a Claude turn that works.
- [ ] Check that the expect script really answers the trust prompt. The 19 and 20 Dec boot logs end at the prompt, so it is unclear whether remote control started on those days.
- [ ] Decide whether either service needs restarting when it crashes. Nothing restarts them until the next boot.
