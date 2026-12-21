# Rebuilding this setup on another phone

Everything below runs on the phone itself. Steps marked **(phone)** are taps in Android; the rest are commands.

## 1. Termux and Debian

1. **(phone)** Install **Termux** and **Termux:Boot** from F-Droid (not the Play Store; the two must come from the same source). Open Termux:Boot once.
2. In Termux:

   ```sh
   pkg update && pkg install proot-distro
   proot-distro install debian
   proot-distro login debian
   ```

3. In Debian:

   ```sh
   apt update && apt install -y curl git gh expect adb
   echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && . ~/.bashrc
   ```

## 2. Claude Code remote control

```sh
curl -fsSL https://claude.ai/install.sh | bash      # native install to ~/.local/bin/claude
claude                                              # sign in once, then exit
IS_SANDBOX=1 claude remote-control --permission-mode bypassPermissions
```

`IS_SANDBOX=1` is needed because Debian runs as root.

## 3. T3 Code

```sh
curl -fsSL https://t3.codes/install.sh | sh
t3 up --yes --headless           # approve the device code in a browser; T3 Connect on, LAN off
t3 project add /root --title "phone (root)"
```

`t3 up` cannot install its background service (no systemd in proot), so the server is started by the boot script with `t3 serve --no-lan`. To start it now:

```sh
IS_SANDBOX=1 setsid nohup t3 serve --no-lan >> ~/.t3/serve.log 2>&1 < /dev/null &
```

A new T3 session needs a project in the environment; without one the environment shows in settings but cannot be picked.

## 4. Start everything at boot

```sh
git clone https://github.com/firofame/android-phone-setup.git ~/android-phone-setup
mkdir -p ~/bin && cp ~/android-phone-setup/bin/claude-rc.exp ~/bin/ && chmod +x ~/bin/claude-rc.exp
T=/data/data/com.termux/files/home
mkdir -p $T/.termux/boot && cp ~/android-phone-setup/termux-boot/start-claude.sh $T/.termux/boot/ && chmod +x $T/.termux/boot/start-claude.sh
```

**(phone)**
- Settings → Apps → Termux and Termux:Boot → Battery → Unrestricted (no optimization).
- Vivo: Settings → Apps → Autostart → enable Termux and Termux:Boot. Other brands have a similar autostart switch.

Logs: `~/claude-boot.log` in Termux, `/root/.t3/serve.log` in Debian.

The wake lock keeps the phone from deep sleep and costs battery. That is the price of always-on remote access.

## 5. ADB to the phone itself (optional)

Lets Claude drive the phone's UI (used for Gemini and debloating).

1. **(phone)** Developer options → Wireless debugging → on → *Pair device with pairing code*.
2. In Debian: `adb pair localhost:<pairing port> <6-digit code>`, then `adb connect localhost:<port shown on the Wireless debugging screen>`.

Wireless debugging turns off after every restart and the port changes; reconnect each time.

## 6. Debloat (optional, phone-specific)

`phone-debloat/removed.txt` is the list removed from a Vivo I2214. Package names differ by brand; review before reusing. Removal was per-user (`pm uninstall --user 0`), and `phone-debloat/restore.sh` reinstalls them.

## 7. Gemini scheduled tasks

These live in the Google account, not on the phone, so they keep running on any device signed in to the same account. Their plans are in `gemini/` in case they need recreating.

Create audio (TTS) schedules from a new conversation in **Task** mode (the header shows Gemini Helium). Schedules created in Chat mode run on Gemini Auto, which cannot generate audio or read PDFs, and editing them from Task mode does not change that. Test one with long-press → Run now.

## 8. GitHub CLI

```sh
gh auth login --web
```

Grant only the scopes you need (`repo` is enough for pushing).

## 9. Troubleshooting

Start with the logs: `~/claude-boot.log` in Termux, `/root/.t3/serve.log` in Debian. Most failures come from the boot environment differing from an interactive shell.

- **`couldn't execute "claude"` at boot.** `proot-distro login debian -- <cmd>` skips `.bashrc`, so `~/.local/bin` is not on PATH. Use full paths in anything the boot script starts.
- **`--dangerously-skip-permissions cannot be used with root`.** The process lacks `IS_SANDBOX=1`. This applies to T3 too, because T3 launches Claude itself.
- **"Trust this folder?" every start.** Trust is never saved for the home folder; `claude-rc.exp` answers it.
- **T3 says "NOT reachable" right after start.** The tunnel needs about two minutes; wait for "reachable" in `serve.log` before restarting.
- **`systemd-inhibit ENOENT` warnings in `serve.log`.** Harmless: proot has no systemd.
- **Odd times.** The phone is on IST and Debian logs in UTC. `ps` shows process start years as 2023; ignore it.
