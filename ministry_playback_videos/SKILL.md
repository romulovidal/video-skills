---
name: ministry_playback_videos
description: Build ministry lyric playback videos with fixed two-line pages, a gold word-by-word sweep, a title-only lead-in when the song starts sung, and a local render.
---

# Make Ministry Playback Videos

## Lay out fixed lyric pages

- Make the lyrics bigger than a normal subtitle so the congregation can read them from a distance.

- Keep the flow always top to bottom and never let a line rise or move when it ends.

- Put exactly two fixed lines on each page and keep the sung line on top with the gold sweep passing word by word.

- Turn the page only when both lines on it have finished, and never turn it while a line is still being sung.

## Add the lead-in when the song starts sung

- Check when the first sung word starts before you build the opening.

- When the song starts sung, with the first word before about 7 seconds and no instrumental intro of 7 seconds or more, open with a lead-in that shows only the title and filling dots.

- Base the lead-in on 5 to 7 seconds and adjust it to the song, because there is no fixed length, only a time that lets people prepare to sing.

- Start the lyrics only when the dots are full, and end the count exactly when the first word starts.

- Never let the title overlap the lyrics, and shift the audio and the lyrics together when you add the lead-in.

- Add the silence in Python and never use ffmpeg adelay for the shift.

- Skip the lead-in when the instrumental intro lasts 7 seconds or more, because the intro already gives people time to prepare.

## Render locally and check the frames before delivery

- Render every playback on this machine and never send a playback to the VPS render API.

- Playbacks are not Studio padrao productions, so the VPS default for Studio productions does not apply to them.

- Pull frames from the opening and from a page turn and look at them before you deliver.

- Confirm the title is gone before the first lyric line appears and the first word lands exactly when the dots finish filling.

- List the lead-in seconds, the first-word time and the render route in the delivery note.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Offer to redo a published playback that still carries the title-over-lyrics defect when the user asks for it, and do not swap a published video without his word.

- When a song has a long instrumental intro, use the intro itself as the preparation time instead of adding a lead-in.
