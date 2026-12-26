# caption-pop

A caption card pops from nothing, overshoots and settles.

| | Reference | Rebuild |
|---|---|---|
| Start | 0.500 s | 0.500 s |
| Duration | 12 frames at 30 fps (0.4 s) | 12 frames |
| Ease | back.out(1.7) | back.out(1.7) |
| Overshoot | 10.2% | 10.2% |

Frame similarity (SSIM): mean 0.997, lowest 5% 0.995.

Source: a test clip generated to prove the learning loop, not anyone's reel.

Use: `captionPop(tl, "#card", 1.2)`, where `#card` is inside the `.clip` element.
