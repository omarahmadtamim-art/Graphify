# Read A (made-up test data, not from a real video)
- 00:12 (heard) Goal: compress screen recordings for the web
- 00:40 (both) Run `ffmpeg -i in.mp4 -c:v libx264 -crf 23 out.mp4`
- 01:30 (seen) Add `-movflags +faststart` so playback starts before the download ends
- 02:10 (heard) Check that the output is smaller than the input
