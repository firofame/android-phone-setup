#!/data/data/com.termux/files/usr/bin/sh
# Runs at phone startup via Termux:Boot.
# Keeps Termux awake, then starts the T3 Code server and Claude remote control inside the Debian container.
# /root/bin/claude-rc.exp (in Debian) answers the folder-trust prompt automatically.
termux-wake-lock
sleep 20   # give Wi-Fi time to connect
LOG=$HOME/claude-boot.log
echo "=== boot $(date)" >> "$LOG"
# T3 Code server (T3 Connect). Runs in the background; log in Debian at /root/.t3/serve.log.
proot-distro login debian -- sh -c 'cd /root && export PATH=/root/.local/bin:$PATH IS_SANDBOX=1 && exec /root/.local/bin/t3 serve --no-lan >> /root/.t3/serve.log 2>&1' &
proot-distro login debian -- /root/bin/claude-rc.exp >> "$LOG" 2>&1
