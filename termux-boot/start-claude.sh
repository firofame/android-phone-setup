#!/data/data/com.termux/files/usr/bin/sh
# Runs at phone startup via Termux:Boot.
# Keeps Termux awake, then starts Claude remote control inside the Debian container.
# /root/bin/claude-rc.exp (in Debian) answers the folder-trust prompt automatically.
termux-wake-lock
sleep 20   # give Wi-Fi time to connect
LOG=$HOME/claude-boot.log
echo "=== boot $(date)" >> "$LOG"
proot-distro login debian -- /root/bin/claude-rc.exp >> "$LOG" 2>&1
