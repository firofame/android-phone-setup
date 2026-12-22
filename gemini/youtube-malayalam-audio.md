# YouTube talk to Malayalam audio (template)

Not a schedule: run it by hand for one video. Start a new Gemini conversation in Task mode (Gemini Neon); TTS doesn't work in Chat mode. Fill in the `<...>` parts and send the two messages one at a time, waiting for the first to finish.

For audio only, skip message 1 and drop "Use what you learned in the fact check to" from message 2.

## 1. Fact check

```text
Fact check this <language> talk by <speaker>: <YouTube URL>

Work from its transcript. Cover every Quran verse, hadith, story of the Prophet ﷺ and the Sahaba, saying attributed to a scholar, fiqh ruling and other factual claim. For each give: video time, the claim, verdict (correct / weak or disputed / inaccurate / no source found), and the source with reference and, for hadith, its grading. Look sources up rather than citing from memory, and say so when you cannot find one. If the transcript may have misheard something, say that instead of blaming the speaker. Start with a short list of the problems, most serious first, then the full table. Save your findings to a file as you go so you never have to start over. Text only for now; I will ask for a Malayalam audio in this chat afterwards.
```

## 2. Malayalam audio

```text
Now make the Malayalam audio of this whole talk (<YouTube URL>), as one MP3. Translate faithfully from the <language> in natural spoken Kerala Muslim Malayalam, one male voice throughout, no summarising and nothing skipped. Use what you learned in the fact check to fix transcript mishearings (names, Arabic, hadith wording), but do not change, correct or comment on what the speaker actually said. Recite Quran and hadith Arabic correctly, followed by the Malayalam meaning. Open with one line saying this is a Malayalam translation of <speaker>'s <title or occasion>. Afterwards compare every part with the transcript, not just that the files exist, and redo any part that was shortened. Check that nothing is missing, repeated or silent, and tell me the length.
```

## Good to know

- The fact check is AI work on an auto transcript. Have a scholar confirm it before relying on it. "No source found" can be wrong: it once missed a hadith that is in Tabarani.
- Neon may shorten long talks. Complete audios came out at about 87% of the video length; a shortened one was 64%.
- The audio keeps the speaker's disputed claims, without a warning.
- Fact check the video itself, in a new conversation. Checking a finished Malayalam audio in an old, long chat got stuck listening to the same segments over and over.
