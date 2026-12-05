# Step 5: Generate VO + Map Timing

## Audition voices

**Narration is ALWAYS ElevenLabs v4** (user rule, 2026-11-07 — no exceptions, no local fallback). Local engines (Kokoro, HeyGen, any other TTS) are discontinued for narration: do not use them, not even for drafts. Without a valid ElevenLabs key, stop and tell the user.

Never use the first voice you find. Audition 2-3 voices from the ElevenLabs account/library with the first sentence of SCRIPT.md, using the ElevenLabs connector (check the character balance before generating in batch). Direction (archetype, emotion tags, pacing written into the text) follows the `direcao-vocal-arquetipos` skill and its LINGUAGEM-V4.md reference. The v4 API does not return timestamps — transcribe separately after (next step).

Pick the voice that sounds most natural and conversational. Listen for pacing — does it breathe between sentences? Does it sound like a person or a robot?

## Generate full narration

Generate the full script as `narration.wav` (or `.mp3`) in the project directory.

## Transcribe for word-level timestamps

```bash
npx hyperframes transcribe narration.wav
```

Produces `transcript.json` with `[{ text, start, end }]` for every word. These timestamps are the source of truth for all beat durations.

## Map timestamps to beats

Go through STORYBOARD.md beat by beat. For each beat:

1. Find the first word of that beat's VO cue in `transcript.json`
2. Find the last word of that beat's VO cue
3. Set `beat.start = firstWord.start`, `beat.end = lastWord.end`
4. Add 0.3-0.5s padding at the end for visual breathing room

Update STORYBOARD.md with real durations. Replace estimated times (e.g., "0:00-0:05") with actual timestamps (e.g., "0.00-3.21s").

Beat boundaries land on word onsets — hard cuts to the VO.

## Update index.html

Update each scene slot's `data-start` and `data-duration` to match the real beat timings from the transcript. Also update the total composition duration and audio element duration.
