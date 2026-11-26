---
name: motion
description: Animate React, vanilla JS and Vue UIs with Motion (formerly Framer Motion): gestures, layout animations, exit animations, scroll-linked effects and springs. Use for UI micro-interactions and page transitions in a React app.
---

# Motion

Repo: https://github.com/motiondivision/motion · Docs: https://motion.dev/docs · Checked against `motion@14`.

## Install

```bash
npm install motion
```

Framer Motion is now Motion. Import from `motion/react`, not `framer-motion`.

## React

```jsx
import { motion, AnimatePresence, useScroll, useTransform } from 'motion/react';

<motion.button
  whileHover={{ scale: 1.05 }}
  whileTap={{ scale: 0.95 }}
  transition={{ type: 'spring', stiffness: 400, damping: 25 }}
/>

<AnimatePresence>
  {open && (
    <motion.div
      key="modal"
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: 20 }}
    />
  )}
</AnimatePresence>

// Shared-element / layout animation
<motion.div layout layoutId="card-123" />

// Scroll-linked
const { scrollYProgress } = useScroll();
const scale = useTransform(scrollYProgress, [0, 1], [1, 1.4]);
<motion.img style={{ scale }} />
```

Staggered children with variants:

```jsx
const list = { show: { transition: { staggerChildren: 0.05 } } };
const item = { hidden: { opacity: 0, y: 10 }, show: { opacity: 1, y: 0 } };
<motion.ul variants={list} initial="hidden" animate="show">
  {items.map((i) => <motion.li key={i.id} variants={item} />)}
</motion.ul>
```

## Vanilla JS

```js
import { animate, scroll, inView, stagger } from 'motion';
animate('.box', { x: 100 }, { duration: 0.5 });
inView('.section', (el) => animate(el, { opacity: 1 }));
```

## Rules

- `AnimatePresence` exit animations need a stable `key` on the direct child.
- Animate `x`, `y`, `scale`, `opacity`. Motion runs those on the compositor; `width`/`height` force layout.
- Use `useReducedMotion()` to swap movement for fades.
- `motion/react-animate-view` (View Transitions) needs React 19.3+; the rest supports React 18.
- `LazyMotion` with `m` components cuts the initial bundle on size-sensitive pages.
- In Remotion, do not use Motion. Animation must come from `useCurrentFrame()` so renders are deterministic.
