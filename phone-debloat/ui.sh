#!/bin/sh
# dump UI texts
adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1
adb shell cat /sdcard/ui.xml | grep -oE 'text="[^"]+"[^>]*bounds="[^"]+"' | sed -E 's/text="([^"]*)".*bounds="([^"]*)"/\1  \2/'
