---
name: anime-js
description: Animate DOM elements, SVG, CSS properties and JS objects with anime.js v4 (timelines, staggers, SVG path drawing, scroll observers). Use for lightweight UI and SVG motion without a framework dependency.
---

# anime.js

Repo: https://github.com/juliangarnier/anime · Docs: https://animejs.com/documentation · Checked against `animejs@4.5`.

## Install

```bash
npm install animejs
```

## v4 API (changed from v3)

v4 uses named exports. `anime({...})` and `anime.timeline()` from v3 tutorials no longer work.

```js
import { animate, createTimeline, stagger, svg, onScroll, utils } from 'animejs';

animate('.card', {
  y: [40, 0],
  opacity: [0, 1],
  delay: stagger(65, { from: 'center' }),
  duration: 700,
  ease: 'outExpo',
});

const tl = createTimeline({ defaults: { duration: 600, ease: 'inOutQuad' } });
tl.add('.logo', { scale: [0, 1] })
  .add('.title', { x: [-50, 0], opacity: [0, 1] }, '-=300')
  .add('.cta', { opacity: [0, 1] }, '+=100');

// Draw an SVG stroke
animate(svg.createDrawable('path'), { draw: ['0 0', '0 1'], duration: 1500 });

// Scroll-driven
animate('.bar', { width: '100%', autoplay: onScroll({ sync: true }) });
```

## Rules

- v4 renames: `easing` is now `ease`, `'easeOutExpo'` is `'outExpo'`, `direction: 'alternate'` is `alternate: true`, `loop: true` stays.
- Timeline position strings: `'-=300'` overlaps the previous step, `'+=100'` adds a gap, a label name anchors to a label.
- Use `transform` shorthands (`x`, `y`, `scale`, `rotate`) over `left`/`top` so the browser composites on the GPU.
- For frame-exact video, pause the animation and call `.seek(ms)` from the frame clock.
- Check `matchMedia('(prefers-reduced-motion: reduce)')` and cut duration to 0 when it matches.
