---
name: matter-js
description: Simulate 2D rigid-body physics in the browser with Matter.js (gravity, collisions, constraints, mouse dragging). Use for falling-tag hero sections, playful UI physics, and 2D physics toys.
---

# Matter.js

Repo: https://github.com/liabru/matter-js · Docs: https://brm.io/matter-js/docs · Checked against `matter-js@0.20`.

## Install

```bash
npm install matter-js
```

## World with walls, bodies and mouse drag

```js
import { Engine, Render, Runner, Bodies, Composite, Mouse, MouseConstraint } from 'matter-js';

const engine = Engine.create();
const render = Render.create({
  element: document.body,
  engine,
  options: { width: 800, height: 600, wireframes: false, background: 'transparent' },
});

const ground = Bodies.rectangle(400, 610, 810, 60, { isStatic: true });
const boxes = Array.from({ length: 20 }, (_, i) =>
  Bodies.rectangle(100 + i * 30, -i * 40, 60, 30, { restitution: 0.4, chamfer: { radius: 8 } }),
);
Composite.add(engine.world, [ground, ...boxes]);

const mouse = Mouse.create(render.canvas);
Composite.add(engine.world, MouseConstraint.create(engine, { mouse, constraint: { stiffness: 0.2 } }));
render.mouse = mouse;

Render.run(render);
Runner.run(Runner.create(), engine);
```

## DOM elements as bodies

Skip `Render`. Each tick, copy `body.position` and `body.angle` into the element's `transform`:

```js
Events.on(engine, 'afterUpdate', () => {
  pairs.forEach(({ el, body }) => {
    el.style.transform = `translate(${body.position.x - w / 2}px, ${body.position.y - h / 2}px) rotate(${body.angle}rad)`;
  });
});
```

## Rules

- `Render` is a debug renderer. For production visuals draw yourself (canvas, DOM, or PixiJS) and use Matter only for the simulation.
- Fast small bodies tunnel through thin walls. Make walls thick (50px+) or raise `engine.positionIterations`.
- Remove the mouse constraint's wheel listener (`mouse.element.removeEventListener('wheel', mouse.mousewheel)`) or it blocks page scroll.
- For a deterministic video render, step manually with `Engine.update(engine, 1000 / fps)` once per frame from frame 0.
- Matter.js is 2D only. Use the `rapier-physics` skill for 3D.
