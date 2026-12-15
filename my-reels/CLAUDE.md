# my-reels: rules

Read this and `TASTE.md` before any editing work in this folder.

## How we work

- Still first, then a half-size rough, then full quality only when Tami says "HQ".
- When footage comes in, make small 720p copies for roughs. Use the originals only for HQ. Never change the originals.
- Build each video in pieces (one per line) so a note only rebuilds that piece. Keep captions as a separate layer.
- Cut from the sound, not the transcript times. Cut in the breath, never inside a word.
- Before cutting, list every spot that needs Tami's ear (said twice, restarts, mumbles, long pauses) with times. Tami checks them.
- For b-roll, send the whole clip with the time on every frame. Tami picks the seconds.
- Match b-roll colour to the main clip. Convert iPhone HDR clips to normal colour first. Show before and after stills.
- One effect per moment, plain talking in between. Real proof only, never invent a number.
- Change only what's in the notes. Save every version as a new number, never overwrite.
- If a note could mean two things, ask one question.
- Check free disk space before every render.
- When Tami approves or rejects something, add it to `TASTE.md`.

## How to talk to Tami

- One step at a time, one question at a time.
- Show pictures (stills, boards) instead of long descriptions.

## Folder map

- `TASTE.md`: Tami's taste. Grows with every approval and rejection.
- `references/`: reels Tami likes, one folder each, with stills and a notes file.
- `footage/raw`, `footage/broll`, `footage/proof`, `footage/sounds`: source files. Not saved to git.
- `reels/`: one folder per video, named `YYYY-MM-DD-short-name`, each with `pieces/`, `roughs/`, `final/` and `notes.md`. Only `notes.md` is saved to git.
- `tools/disk_guard.sh`: stops any render when free disk is under 5 GB. Wired up in the repo's `.claude/settings.json`.

## This machine

This folder is usually opened in a cloud session, which resets between sessions.

- Video files are not in git, so footage and renders have to be re-uploaded after a reset.
- Tools needed: ffmpeg, yt-dlp, faster-whisper, whisper-cpp, HyperFrames, Remotion, and the recipes from `github.com/naomimetzger/cookbook` in `~/.claude/skills/`. Check they exist before starting and reinstall what's missing.
- faster-whisper needs `av<17` (newer versions break it) and `HF_HUB_DISABLE_XET=1` set when it downloads a model.
- Instagram, TikTok, YouTube and X are blocked from the cloud machine, so reference reels have to be uploaded as files.
