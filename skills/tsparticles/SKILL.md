---
name: tsparticles
description: Add configurable particle backgrounds, confetti, fireworks and link-network effects with tsParticles, in vanilla JS, React, Vue or Angular. Use for decorative particle effects driven by a JSON config.
---

# tsParticles

Repo: https://github.com/tsparticles/tsparticles · Docs: https://particles.js.org · Checked against `@tsparticles/engine@4`.

## Install

```bash
npm install @tsparticles/engine @tsparticles/slim
# one-shot effects
npm install @tsparticles/confetti @tsparticles/fireworks
# React
npm install @tsparticles/react
```

## Vanilla

```js
import { tsParticles } from '@tsparticles/engine';
import { loadSlim } from '@tsparticles/slim';

await loadSlim(tsParticles);   // load features BEFORE tsParticles.load

await tsParticles.load({
  id: 'tsparticles',            // id of a container div
  options: {
    background: { color: 'transparent' },
    fpsLimit: 60,
    particles: {
      number: { value: 80, density: { enable: true } },
      color: { value: '#ffffff' },
      links: { enable: true, distance: 150, opacity: 0.4 },
      move: { enable: true, speed: 1.5 },
      size: { value: { min: 1, max: 3 } },
    },
    interactivity: { events: { onHover: { enable: true, mode: 'grab' } } },
    detectRetina: true,
  },
});
```

Confetti burst:

```js
import { confetti } from '@tsparticles/confetti';
confetti({ particleCount: 120, spread: 70, origin: { y: 0.6 } });
```

## Rules

- Load the bundle (`loadSlim`, `loadFull`, or single plugins) before `tsParticles.load`. Loading plugins afterwards does nothing.
- Prefer `@tsparticles/slim` over `loadFull`. Add individual plugins for the one feature you need.
- Keep particle counts under 150 on mobile, or set `fpsLimit: 30`.
- Use the editor at https://particles.js.org to build a config, then paste the JSON.
- Respect `prefers-reduced-motion`: skip loading or set `move.enable: false`.
- v3 configs mostly load in v4, but check the repo's migration notes if options are ignored.
