# Graphify

Two Claude Code skills. Clone this repo, open it in Claude Code, and trust the folder when asked.

| Ask for | Skill | What you get |
|---|---|---|
| "Make an agent from this video: `<YouTube link>`" | `youtube-to-agent` | Two independent reads of the tutorial, a spec that marks where they disagree, and an agent built from it |
| "Edit this take" or "Learn the zoom at 0:03 in this reel" | `video-editor` | A finished MP4, or a move saved in `video-studio/library/` to use again |

## Set up your computer

1. Install Node.js 22.19 or later, Python 3.10 or later, and FFmpeg.
2. For YouTube links, install yt-dlp and Deno: `brew install yt-dlp` on a Mac, or see the
   [claude-video guide](https://github.com/bradautomates/claude-video#missing-tools).
3. For `youtube-to-agent`, create a free key at https://aistudio.google.com/apikey and set it as
   `GEMINI_API_KEY` in your shell profile. Never commit it.
4. For `video-editor`, run `npx hyperframes skills update`. To stop HyperFrames sending usage data, run
   `npx hyperframes telemetry disable`.
5. To copy motion from live websites, install [Bun](https://bun.sh).

This repo is public. Video, audio and `.env` files are ignored by git so that they can't be published by
accident, which also means you need to back up your footage and renders yourself. Your editing rules,
decision logs and specs are committed, so keep private details out of them.

## Other people's code used here

- [claude-video](https://github.com/bradautomates/claude-video) (MIT) is switched on in
  `.claude/settings.json`, fixed at v0.3.2. Its `watch` skill may run shell commands without asking.
- [reanimate](https://github.com/NiazMorshed2007/reanimate) (MIT) is copied into
  `.claude/skills/reanimate` from commit `3f7a55a`.
- [HyperFrames](https://github.com/heygen-com/hyperframes) (Apache 2.0) is downloaded by `npx` when used.
