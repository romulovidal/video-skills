---
name: video_reading_time_pacing
description: Calculate on-screen reading time from character count, hold each text beat long enough for viewers to read it, and measure the pauses between spoken lines against the set standard before producing a narrated video.
---

# Video Reading Time Pacing

## Calculate the hold for every text beat

- Count every character the viewer must read in a beat, including spaces and punctuation, before you set its duration.

- Divide the character count by 15 to get the reading time in seconds, and never guess a hold from how the beat feels.

- Hold a narrated beat for its full speech time, about 7 to 8 seconds for a typical beat, and use the longer of the speech time and the calculated reading time.

- Hold a silent beat for at least its calculated reading time, and add still time after any drawing animation finishes before the beat can end.

- Keep a verse card still for 5 to 6 seconds after it is fully visible, and keep a diagram still for 4 to 5 seconds after it is fully visible.

- Keep at least 4 seconds of still reading time after a drawing animation finishes, even when the calculated reading time is shorter.

- Never shorten a hold to fit a target total duration, and trim words or split the beat across two beats instead.

## Measure the pauses between spoken lines

- Apply the pause standard to every narrated video, including prayers and devotionals, and measure the pauses in the finished audio rather than in the script.

- Use 0.4 to 0.6 seconds between linked phrases inside one idea, 0.8 to 1.2 seconds when the idea changes, and 1.5 to 2.0 seconds after a verse and after a refrain so the idea can settle.

- Vary the pauses so no two in a row are equal, and never leave a 0.00 second gap between lines or a dry silence inside a sentence.

- Separate a pause problem from a take problem before you fix it, because a muffled or low take needs a re-record while glued or identical pauses need only re-spacing.

- Never leave reticences in text sent to the voice when they can open a silence hole inside a sentence, and use a full stop when the sentence ends there.

- Measure every pause between lines in the finished audio, record each pause with its duration in the REVIEW.md for the video, and reject the audio when any pause is 0.00 seconds or when most pauses share one identical value.

- Re-space the lines without regenerating the voice when only the pauses are wrong, and re-measure the re-spaced audio before you post it.

## Check the pacing before you deliver

- List every beat in the delivery note with its text, its character count, its calculated reading time and its planned hold.

- List the measured pause after each spoken line in the delivery note, with its duration and the pause band it belongs to.

- Measure the rendered video and confirm each hold matches the planned hold, and fix any beat that runs short before you deliver.

- Treat a viewer report that text is too fast as a calculation error, and recalculate the beat instead of adding a guessed extra second.

- Report the total video duration that the calculated holds produce, and let that total stand even when it is longer than the first draft.

## Available connectors

- ElevenLabs (conector configurado) for the narration timing that sets the length of a spoken beat.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Split a long text across two beats when one beat would need a hold the viewer will not wait for.

- Cut words from a beat when its calculated reading time exceeds the time the scene can hold.

- Read a beat aloud at a natural pace as a sanity check, and keep the calculated hold when the spoken pace and the calculation disagree.
