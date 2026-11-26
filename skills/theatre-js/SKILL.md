---
name: theatre-js
description: Author keyframed motion with a visual timeline editor using Theatre.js, for DOM, three.js or React Three Fiber. Use when camera moves or choreography need hand-tuned curves that are easier to design in an editor than in code.
---

# Theatre.js

Repo: https://github.com/theatre-js/theatre · Docs: https://www.theatrejs.com/docs · Checked against `@theatre/core@0.7`.

## Install

```bash
npm install @theatre/core @theatre/studio
# with R3F
npm install @theatre/r3f
```

`@theatre/studio` is the editor. Load it only in development.

## Plain JS

```js
import { getProject, types } from '@theatre/core';
import state from './state.json'; // exported from Studio

if (import.meta.env.DEV) {
  const studio = (await import('@theatre/studio')).default;
  studio.initialize();
}

const project = getProject('Hero', { state });
const sheet = project.sheet('Intro');
const box = sheet.object('Box', {
  x: types.number(0, { range: [-500, 500] }),
  opacity: types.number(1, { range: [0, 1] }),
});

box.onValuesChange(({ x, opacity }) => {
  el.style.transform = `translateX(${x}px)`;
  el.style.opacity = opacity;
});

project.ready.then(() => sheet.sequence.play({ iterationCount: Infinity }));
```

## R3F

```jsx
import { SheetProvider, editable as e, PerspectiveCamera } from '@theatre/r3f';
<Canvas>
  <SheetProvider sheet={sheet}>
    <PerspectiveCamera theatreKey="Camera" makeDefault position={[5, 5, -5]} />
    <e.mesh theatreKey="Cube"><boxGeometry /><meshStandardMaterial /></e.mesh>
  </SheetProvider>
</Canvas>
```

## Rules

- Keyframes live in Studio's local storage until you export. Export `state.json` from the project menu and commit it, or production plays nothing.
- Wait on `project.ready` before calling `sequence.play()`.
- Scroll-linked: set `sheet.sequence.position = progress * duration` instead of `play()`.
- Video export (Remotion/HyperFrames): set `sequence.position = frame / fps` every frame so output is deterministic.
- Development has been slow since 2024. Check the repo's open issues before relying on it for a long-lived product.
