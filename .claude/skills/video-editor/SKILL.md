---
name: video-editor
description: Edit raw takes into finished videos with HyperFrames, learn editing moves from reels the user likes, and get better with each video. Use whenever the user wants raw footage, a talking-head clip, a reel, short or TikTok edited, captioned, trimmed or rendered; shares a reel or video and says "copy this edit", "learn this style", "I like this zoom/caption/transition"; or asks what the editor has learned, its rules, its moves or its B-roll.
---

# Video editor

HyperFrames does the editing and rendering, on this computer. This skill adds what it lacks:
a library of moves the user likes, and a memory of how they like their videos cut.

Everything lives in `video-studio/`:

| Path | What it holds |
|---|---|
| `RULES.md` | Rules the user approved. Read it before every edit and follow it |
| `library/moves/<name>/` | One learned move: `move.js` to reuse, `MOVE.md` with its measurements |
| `library/broll/INDEX.md` | One line per clip: file, what it shows, length, source, whether it may be reused |
| `projects/<slug>/` | One video: the HyperFrames project and its `decisions.md` |

Footage and renders are kept out of git, so tell the user to back up their originals.

## Setup, once per computer

    npx hyperframes doctor           # Node 22.19+, FFmpeg, Chrome
    npx hyperframes skills update    # HyperFrames' own skills; read /hyperframes first

HyperFrames sends usage data by default. Tell the user, and run
`npx hyperframes telemetry disable` if they don't want that.

## Edit a video

1. Read `RULES.md` and the names in `library/moves/`. A request in this chat beats a rule.
2. `npx hyperframes init video-studio/projects/<slug> --video <take> --skip-skills`. This copies
   the take, so the original is never touched. Add `--resolution portrait` for reels. If
   `ffprobe -show_streams` gives `color_space=unknown` for the take, its colours can shift slightly, so
   compare a rendered frame with the take and tell the user if you see it.
3. Find what to cut: silences with `npx hyperframes audio <take> --only silence`, and false starts,
   repeats and filler from the transcript that `init` makes (the first one is slow: it builds a
   local speech model). Leave about 0.1 s around speech so
   that words aren't clipped.
4. Cut without re-encoding: one `<video>` clip per kept part, all from the same file, with
   `data-media-start` as the in-point.
5. Add moves by copying `move.js` into the project's `assets/`. Use B-roll from the index only. On a
   1080x1920 video, keep captions where no app covers them: 120 to 888 px across and 288 to 840 px down.
   Below that, down to 1248 px, stay left of 780 px. A caption centred on the frame breaks this.
6. `npx hyperframes check`, fix every error, then `npx hyperframes preview`. The user can drag, trim,
   split and resize clips on its timeline. Read their changes with `npx hyperframes history` before
   editing again, so that you build on them.
7. `npx hyperframes render -q high` once they are happy. Watch frames of the result yourself
   (`npx hyperframes measure frames <render> --every 1`) before you call it done.

## Learn a move from a video

The user supplies a video file. For an Instagram or TikTok link, ask them for a screen recording
or the saved file. Take the motion only: the clip, music, logo and words belong to whoever made them.

1. Agree on one move and its time range, such as "the caption pop at 0:03".
2. Measure it. Eyeballed timings are usually wrong by several frames.

       npx hyperframes measure events ref.mp4 --map
       npx hyperframes measure curve ref.mp4 --start 2.9 --end 3.8 --roi x,y,w,h

   `curve` returns start, duration, overshoot and the closest GSAP ease. It needs one element on
   a flat background. Over moving footage its numbers are wrong, so mask the element first. If it has
   a solid colour, this turns it white on black, and `curve` can then measure `mask.mp4`:

       ffmpeg -i ref.mp4 -vf "format=rgba,colorkey=0xFFD60A:0.04:0,alphaextract,negate,format=yuv420p" -an -crf 12 mask.mp4

   Take the colour from a frame (`measure frames --at`). Try tolerances of 0.02, 0.04 and 0.06, look at
   the masks, and use the one where the whole element is white and little else is. It should also have
   the lowest `rmse` for `w` or `h`. If no tolerance gives a clean mask, step through single frames with
   `measure frames --range` and note size or position on each.
3. Rebuild it in a scratch project as a function in `move.js`, then render.
4. Compare, fix the biggest difference, and repeat:

       npx hyperframes measure curve ref.mp4 --start 2.9 --end 3.8 --roi x,y,w,h --compare mine.mp4
       npx hyperframes diff ref.mp4 mine.mp4

   It matches when start and duration are within 1 frame, the ease is the same family, overshoot is
   within 2 points, and `diff` passes. If the words or footage differ on purpose, judge by `curve` or by
   matching frames, not by `diff`. After five rounds, stop and tell the user what is still off.
5. Show the user both side by side (`diff --sbs`). Save the move when they agree, with its numbers,
   source and any remaining difference in `MOVE.md`.

For motion on a live website, use the `reanimate` skill in this repo, which films the page itself. It
needs Bun (https://bun.sh). The npm package named `reanimate` is something else, so don't install that.

## Learn from each video

While editing, log each real choice in `projects/<slug>/decisions.md`:

    | Time | Decision | Why | Asked for by |

Include what the user changed or rejected, since that teaches the most. When the video is done:

1. Pick at most three notes that would apply to future videos.
2. Ask about each one: "Make this a rule?"
3. Add only the approved ones to `RULES.md`, with the date and the project they came from. Silence or
   "looks good" about the video is not approval of a rule. One unapproved rule would quietly shape every
   later video.

If a new rule contradicts an old one, show both and let the user choose. Remove a rule when asked.
