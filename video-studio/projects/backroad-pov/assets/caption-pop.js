// caption-pop: a caption card pops from nothing, overshoots by about 10% and settles.
// Animate an element inside the .clip, never the .clip itself.
function captionPop(tl, target, at) {
  tl.fromTo(target, { scale: 0 }, { scale: 1, duration: 0.4, ease: "back.out(1.7)" }, at);
}
