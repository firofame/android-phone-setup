---
name: phone-boot-startup
description: How T3 Code and Claude remote-control auto-start on the phone (Termux:Boot -> proot Debian) and the env pitfalls
metadata:
  type: project
---
Termux:Boot script `/data/data/com.termux/files/home/.termux/boot/start-claude.sh` (log: `~/claude-boot.log` in Termux home) starts, inside proot Debian, `t3 serve --no-lan` (log `/root/.t3/serve.log`) and `/root/bin/claude-rc.exp` (expect script answering the folder-trust prompt).

**Why:** On 2026-12-21 both failed after boot: `proot-distro login -- cmd` has no login shell, so `~/.local/bin` wasn't on PATH (claude not found), and T3 lacked `IS_SANDBOX=1`, so its Claude turns died with "--dangerously-skip-permissions cannot be used with root".
**How to apply:** Anything launched from the boot script needs absolute paths and `IS_SANDBOX=1`. T3 tunnel shows "NOT reachable" for ~2 min after start before connecting, which is normal.
