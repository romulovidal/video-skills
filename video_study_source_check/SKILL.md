---
name: video_study_source_check
description: Verify the exact clip behind a study link and trace every measured claim to a fresh measurement of that file before writing a ficha or updating patterns.
---

# Verify the Video Study Source Before Analysis

## Identify the exact clip first

- Record the link, the platform, the author, the duration, the opening words and one distinctive marker from the clip the user described before you download anything.

- List every candidate clip when a share link or a post resolves to more than one video, with duration and opening words for each candidate.

- Choose only the candidate that matches the duration, the opening words and the distinctive marker together, and never choose a lookalike by topic alone.

- Ask the user to confirm the candidate when two clips share a topic or an author or when the link gives no duration, and stop the study until the choice is settled.

## Confirm the downloaded file matches the link

- Measure the downloaded file with `ffprobe` and read its duration, then compare that duration with the duration recorded from the link.

- Transcribe the first 30 seconds of the downloaded file and compare the opening words and the distinctive marker with the link and with the user description.

- Stop and re-download the correct candidate when the duration or the opening words do not match, and write no ficha from the mismatched file.

- Record the verified file path, duration, opening words and distinctive marker in an identity block at the top of the ficha.

## Trace every measured claim to a fresh measurement

- Run the transcript, silence detection and loudness measurement on the verified file in the same study session before you write any number in the ficha.

- Write only timestamps, pause durations, counts and structure boundaries that you can point to in that fresh transcript or measurement output.

- Re-run the measurement from the verified file after any re-download, correction or replacement, and never carry a number forward from an earlier draft or from a different file.

- Record a value as not measured when the tool for it fails, and leave it out of any pattern claim until the measurement succeeds.

## Keep wrong studies out of the pattern library

- Hold any update to `./aprendizado-videos/PADROES.md` until the source identity block is verified and every number in the ficha traces to the fresh measurement.

- Correct the ficha first when an error is found later, then remove or revise every pattern that came from the wrong ficha and note the correction in the pattern file.

- Treat a pattern as confirmed only when it appears in two verified fichas, and mark a single verified ficha observation as a hypothesis.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Ask the user for the exact opening line or the exact duration when the link alone does not settle which clip is the right one.

- Compare the candidate clips side by side on duration and opening words instead of opening the most familiar one first.

- Re-check the identity block before you reuse an old ficha as a brief for a new production.
