---
name: gemini-schedules-task-mode
description: Gemini scheduled tasks keep the mode they were created in; audio/TTS only works for ones created fresh in Task mode
metadata:
  node_type: memory
  type: project
  originSessionId: e38fb8e9-8595-5397-90b4-8e83b70439e0
  modified: 2026-12-20T00:52:42.764Z
---

User runs daily Malayalam audio schedules in Gemini on their phone (driven by me over adb, helper scripts in /root/phone-debloat): "Deliver daily Quran ruku audio", "Fazail-e-Amaal Malayalam audio v2", "Fazaaile Sadaqaat Malayalam audio v2", all 4:30 AM daily.

**Why:** Schedules created in Chat mode run on "Gemini Auto" and cannot generate audio or read PDFs; sending an edit from Task mode only updates them, it does not change the mode. Schedules created fresh in Task mode run on "Gemini Helium" and produce WAV files (verified 2026-12-20).

**How to apply:** To create or fix a Gemini audio schedule, start a new conversation, tap Task (header shows Gemini Helium), and ask it to create a NEW separate schedule. Test with long-press → Run now on the Scheduled list.
