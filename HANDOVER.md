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

## Rejected: full Malfoozat translation

23 Dec 2026: Gemini refused to translate or read out the Malfoozat of Maulana Ilyas in full because the book is under copyright. The schedule is therefore a lesson that explains the teachings in its own words. Don't change it back to a full reading. The source is the Urdu original, at the user's request for authenticity; don't swap in the English edition, even though its text is easier to read. Its Gemini schedule was deleted on 25 Dec 2026 at the user's request; the plan stays in `gemini/`.
