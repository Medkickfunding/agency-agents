---
name: motion-canvas
description: Produce code-driven explainer videos with Motion Canvas (TypeScript generators, signals, a live preview editor, and a renderer). Use for animated diagrams, code walkthroughs and technical explainers rendered to video.
---

# Motion Canvas

Repo: https://github.com/motion-canvas/motion-canvas · Docs: https://motioncanvas.io/docs · Checked against `@motion-canvas/core@3`.

## Start a project

```bash
npm init @motion-canvas@latest
cd my-animation && npm install && npm start   # editor at localhost:9000
```

## Scene

```tsx
import { makeScene2D, Circle, Txt, Code } from '@motion-canvas/2d';
import { all, createRef, waitFor, chain } from '@motion-canvas/core';

export default makeScene2D(function* (view) {
  const circle = createRef<Circle>();
  const label = createRef<Txt>();

  view.add(<>
    <Circle ref={circle} size={0} fill="#4f7cff" />
    <Txt ref={label} y={200} fill="white" fontSize={64} opacity={0} text="Hello" />
  </>);

  yield* circle().size(240, 0.8);
  yield* all(
    circle().position.x(-300, 1),
    label().opacity(1, 0.6),
  );
  yield* waitFor(0.5);
  yield* chain(circle().scale(1.2, 0.2), circle().scale(1, 0.2));
});
```

Register scenes in `src/project.ts` with `makeProject({ scenes: [...] })`.

## Rules

- `yield*` runs a tween and waits for it. `all(...)` runs tweens in parallel, `chain(...)` in sequence, `sequence(delay, ...)` staggers them.
- Calling a signal with no argument reads it, with a value sets it, with a value and duration tweens it.
- Use `createSignal` for derived values (a label that tracks a position) rather than updating both by hand.
- `<Code>` with `code().code.edit(...)` or `selection` gives animated code diffs for walkthroughs.
- Voice-over sync: put the audio in `project.ts` (`audio: './vo.mp3'`) and place `waitUntil('event')` markers, then drag them in the editor.
- Render from the editor's Render tab. For MP4 install `@motion-canvas/ffmpeg` and add it to the Vite plugin config.
