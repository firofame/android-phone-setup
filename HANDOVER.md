# Phone setup handover

As of 21 Dec 2026. Covers only what the code and the other docs don't tell you.

For what lives where, see [README.md](README.md). For lasting gotchas and fixes, see the Troubleshooting section of [SETUP.md](SETUP.md).

## Current state

Both services are running, but neither was started by the boot script today. The boot fixes are pushed but have not been through a real reboot.

| Date (IST) | Event |
| --- | --- |
| 21 Dec, ~06:55 | Boot fixes pushed to `main` as commit `8ba2842` |
| 21 Dec, 06:46 | T3 server restarted by hand with `IS_SANDBOX=1`; tunnel reachable again at 06:49 |
| 21 Dec, morning | Claude remote control started by hand by the user, in the foreground of a Termux tab |
| 21 Dec, 05:14 | Boot ran. Claude remote control failed (`claude` not on PATH). T3 started, but every agent turn failed (root without `IS_SANDBOX=1`) |

The hand-started remote control lives in that Termux tab. Closing the tab, or Android killing Termux, stops it until the next boot.

## Open items

The main unknown is whether a cold boot now brings both services up on its own.

- [ ] Reboot the phone and confirm both services come up: `claude-boot.log` shows remote control past the trust prompt, and `serve.log` shows T3 reachable with a Claude turn that works.
- [ ] Check that the expect script really answers the trust prompt. The 19 and 20 Dec boot logs end at the prompt, so it is unclear whether remote control started on those days.
- [ ] Decide whether either service needs restarting when it crashes. Nothing restarts them until the next boot.

## Decisions (why)

- Everything starts from Termux:Boot (wake lock, wait for Wi-Fi) so the phone recovers unattended after reboot.
- `~/.local/bin` is put on PATH at boot because the T3 server didn't find its tools otherwise.
- No CI: these are device scripts, tested on the phone.

## Rejected options

- None recorded yet. Add them here as they come up.
