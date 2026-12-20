#!/bin/sh
# Restore apps removed by debloat
while read p; do adb shell cmd package install-existing "$p"; done < /root/phone-debloat/removed.txt
