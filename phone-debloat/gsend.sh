#!/bin/sh
# usage: gsend.sh <y-of-schedule-row> "<message>"  -- opens a Gemini scheduled item's chat and types a message (does not send)
Y=$1; P=$2
adb shell am start -n com.google.android.apps.bard/.shellapp.BardEntryPointActivity >/dev/null 2>&1; sleep 3
adb shell input tap 110 176; sleep 2; adb shell input tap 290 573; sleep 3
adb shell input tap 400 $Y; sleep 4
adb shell input tap 480 2208; sleep 1.5
adb shell input keycombination 113 29; sleep 0.5; adb shell input keyevent 67; sleep 1
E=$(printf '%s' "$P" | sed 's/ /%s/g'); adb shell "input text '$E'"; sleep 3
