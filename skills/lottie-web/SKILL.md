---
name: lottie-web
description: Play After Effects animations exported as Lottie JSON in the browser with lottie-web, including scroll- and hover-controlled playback. Use when a designer hands over a Bodymovin/Lottie file or the task needs vector animation that stays crisp at any size.
---

# lottie-web

Repo: https://github.com/airbnb/lottie-web · Checked against `lottie-web@5.13`.

## Install

```bash
npm install lottie-web
```

## Play an animation

```js
import lottie from 'lottie-web/build/player/lottie_light'; // SVG-only, smaller

const anim = lottie.loadAnimation({
  container: document.getElementById('hero'),
  renderer: 'svg',
  loop: true,
  autoplay: true,
  path: '/animations/hero.json',
});

anim.setSpeed(1.5);
anim.playSegments([0, 60], true);
anim.addEventListener('complete', () => {});
```

Scroll-scrubbed:

```js
const anim = lottie.loadAnimation({ container, renderer: 'svg', autoplay: false, path });
anim.addEventListener('DOMLoaded', () => {
  addEventListener('scroll', () => {
    const p = scrollY / (document.body.scrollHeight - innerHeight);
    anim.goToAndStop(p * anim.totalFrames, true);
  });
});
```

## Rules

- `lottie_light` drops the expression engine and is SVG-only. Use the full build only when the file uses AE expressions, since the full build calls `eval`, which a strict CSP blocks.
- Call `anim.destroy()` on unmount. React components that skip it leak animations.
- `renderer: 'canvas'` is faster for heavy files. `'svg'` is sharper and lets CSS reach individual layers.
- Lottie files with embedded raster images are large. Ask the designer to export with images as separate assets or convert them to vectors.
- For frame-exact video, use `goToAndStop(frame, true)` driven from the composition frame.
- `@lottiefiles/dotlottie-web` plays `.lottie` (zipped) files and is the newer runtime from LottieFiles. Pick it if the files arrive as `.lottie`.
