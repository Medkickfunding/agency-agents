---
name: p5-js
description: Write creative-coding sketches with p5.js (2D canvas and WebGL): generative art, data art, interactive toys and audio-reactive visuals. Use for quick visual experiments and generative graphics.
---

# p5.js

Repo: https://github.com/processing/p5.js · Reference: https://p5js.org/reference · Checked against `p5@2.4`.

## Install

```bash
npm install p5
```

Or one script tag for a standalone sketch: `https://cdn.jsdelivr.net/npm/p5@2.4.0/lib/p5.min.js`.

## p5 2.x sketch

```js
let img;

async function setup() {
  createCanvas(800, 800);
  img = await loadImage('photo.jpg');   // 2.x: await in setup, no preload()
  noStroke();
}

function draw() {
  background(12);
  for (let i = 0; i < 200; i++) {
    const a = i * 0.1 + frameCount * 0.01;
    const r = 300 * noise(i * 0.05, frameCount * 0.005);
    fill(255, 120 + 100 * sin(a), 200, 180);
    circle(width / 2 + r * cos(a), height / 2 + r * sin(a), 6);
  }
}
```

Instance mode (for bundlers and multiple sketches per page):

```js
import p5 from 'p5';
new p5((p) => {
  p.setup = () => p.createCanvas(400, 400);
  p.draw = () => { p.background(220); p.circle(p.mouseX, p.mouseY, 40); };
}, document.getElementById('sketch'));
```

## Rules

- p5 2.0 removed `preload()`. Make `setup` async and `await` loaders. 1.x tutorials that use `preload` need that change.
- Use instance mode inside React, Vue, or any bundled app. Global mode pollutes `window`.
- `randomSeed()` and `noiseSeed()` make generative output reproducible. Log the seed so a good result can be regenerated.
- `pixelDensity(1)` before heavy pixel work, or retina screens process 4x the pixels.
- `saveCanvas('out', 'png')` exports a frame. For video, use `saveGif()` or capture frames and encode with the `ffmpeg` skill.
- p5.sound is a separate package in 2.x (`p5.sound` addon).
