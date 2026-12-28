# Graphify

Claude Code skills and settings. Clone this repo, open it in Claude Code, and trust the folder when asked.

| Ask for | Skill | What you get |
|---|---|---|
| "Make an agent from this video: `<YouTube link>`" | `youtube-to-agent` | Two independent reads of the tutorial, a spec that marks where they disagree, and an agent built from it |
| "Edit this take" or "Learn the zoom at 0:03 in this reel" | `video-editor` | A finished MP4, or a move saved in `video-studio/library/` to use again |
| "Cut the pauses and make this vertical" | `ffmpeg-skill` | A quick edit in one step, checked for size, length and loudness |
| "Add sound effects to this animation" | `sound-effects` | Free sounds timed to each move, over music you choose. For silent videos: it replaces the sound |
| "ICM this" or "Structure this folder for agents" | `icm-architect` | A project split into one folder per step, so Claude reads only what each step needs |
| `/egm:egm-review <design file>` | Elephant Goldfish (`egm`) | A plan checked by fresh reviewers who haven't seen your chat, before any code is written |
| "Security-test my app" | `penetration-testing-with-strix` | Proven security holes and how to fix them. Needs Strix, below. Only test apps you own |
| "Design a landing page for ..." | `frontend-design` | A page with its own look, planned and reviewed before it is built |
| `/grill-me <your plan>` | `grill-me` | Rounds of questions, each with a suggested answer, until the plan has no gaps |

## Settings that save usage

- **Ponytail** steers Claude to the smallest change that works. On your computer it is on in every session:
  say "stop ponytail" to turn it off, or `/ponytail lite` for a lighter version. Cloud sessions don't load
  plugins from a repo, so there `CLAUDE.md` asks for the Ponytail skill on your Claude account, if you have it.
- **Auto-compact** runs near 400,000 tokens, so long chats are summarised before they get expensive.
  Change `autoCompactWindow` in `.claude/settings.json` to move it.
- **Workers**: the main chat plans and checks, `builder` (Sonnet) builds, and `quick-task` (Haiku) does
  small jobs. They live in `.claude/agents/`, and `CLAUDE.md` says when to use them. Pick Opus for the
  main chat with `/model opus`.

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

## Optional tools for your computer

These don't run from the repo. Install one with `scripts/install-tools.sh <name>`, or several by listing them:

| Name | What it does | Before you use it |
|---|---|---|
| `agent-reach` | Lets Claude read Reddit, X, LinkedIn, YouTube and more | Needs [uv](https://docs.astral.sh/uv/). You log in to some sites yourself, and a site may object to automated reading |
| `strix` | Attacks your own app to find security holes | Needs uv, Docker and an AI key, which costs money per scan. Sends usage data unless `STRIX_TELEMETRY=0` |
| `freellmapi` | Pools free AI models behind one address | You add free keys from each provider. Weaker than Claude, and your prompts go to those providers |
| `ruflo` | Runs teams of agents | Takes about 1.9 GB and can use far more of your Claude limit. Its hooks run on every command and edit. Installed for this folder on your computer only |

## Other people's code used here

- [claude-video](https://github.com/bradautomates/claude-video) (MIT) is switched on in
  `.claude/settings.json`, fixed at v0.3.2. Its `watch` skill may run shell commands without asking.
- [reanimate](https://github.com/NiazMorshed2007/reanimate) (MIT) is copied into
  `.claude/skills/reanimate` from commit `3f7a55a`.
- [Ponytail](https://github.com/DietrichGebert/ponytail) (MIT) is switched on in `.claude/settings.json`,
  fixed at v5.4.0. Its hooks run by themselves at the start of each session and on each prompt.
- [icm-architect](https://github.com/RinDig/icm-architect) (MIT) is copied into
  `.claude/skills/icm-architect` from commit `8bc2f56`.
- [Elephant-Goldfish Model](https://github.com/google/elephant-goldfish-model) (Apache 2.0) is switched on in
  `.claude/settings.json`, fixed at v0.2.0.
- Two [Strix](https://github.com/usestrix/strix) skills (Apache 2.0) are copied into `.claude/skills` from v1.8.1.
- [frontend-design](https://github.com/anthropics/skills) (Apache 2.0) is copied into `.claude/skills` from
  commit `719bc4d`.
- [grill-me and grilling](https://github.com/mattpocock/skills) (MIT) are copied into `.claude/skills` from
  commit `a4351dd`. `grill-me` starts `grilling`, so keep both.
- [ffmpeg-skill](https://github.com/kajisho5/ffmpeg-skill) (MIT) is copied into `.claude/skills` from v5.5.2, with
  its version fixed and a note on captions. `npx` downloads the program the first time. For automatic captions
  and removing "um"s, run `npx -y ffmpeg-skill@5.5.2 setup speech` once (250 MB).
- [sound-effects](https://github.com/Barty-Bart/motion-graphics) (MIT) is copied into `.claude/skills` from commit
  `3d83d98`, with a warning about speech. Its bundled sounds are CC0, listed in its `LICENSES.md`.
- `scripts/install-tools.sh` downloads [Agent Reach](https://github.com/Panniantong/Agent-Reach),
  [FreeLLMAPI](https://github.com/tashfeenahmed/freellmapi) and [Ruflo](https://github.com/ruvnet/ruflo)
  (all MIT), and Strix, at fixed versions.
- [HyperFrames](https://github.com/heygen-com/hyperframes) (Apache 2.0) is downloaded by `npx` when used.
