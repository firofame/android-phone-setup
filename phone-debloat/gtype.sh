#!/bin/sh
# usage: gtype.sh "<schedule name substring>" "<message>" -- opens that schedule's chat in Gemini and types message (no send)
N=$1; P=$2
adb shell am start -n com.google.android.apps.bard/.shellapp.BardEntryPointActivity >/dev/null 2>&1; sleep 3
adb shell input tap 110 176; sleep 2; adb shell input tap 290 573; sleep 3
L=$(/root/phone-debloat/ui.sh | grep "$N" | head -1); Y=$(echo "$L" | grep -oE '\[[0-9]+,[0-9]+\]$' | grep -oE ',[0-9]+' | tr -d ',')
[ -z "$Y" ] && { echo "schedule not found"; exit 1; }
adb shell input tap 400 $((Y-25)); sleep 4
adb shell input tap 450 2208; sleep 2
E=$(printf '%s' "$P" | sed 's/ /%s/g'); adb shell "input text '$E'"; sleep 10
