#!/bin/sh
# Restore apps removed by debloat
# </dev/null: adb shell would otherwise read the rest of the list, and only the first app would come back.
while read -r p; do [ -n "$p" ] && adb shell cmd package install-existing "$p" </dev/null; done < "${1:-/root/phone-debloat/removed.txt}"
