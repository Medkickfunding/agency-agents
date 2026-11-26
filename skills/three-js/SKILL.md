---
name: three-js
description: Build 3D scenes in the browser with three.js (WebGL/WebGPU). Use when the task needs a 3D hero, product viewer, shader effect, particle field, or any scene graph rendered with plain JavaScript rather than React.
---

# three.js

Repo: https://github.com/mrdoob/three.js · Docs: https://threejs.org/docs · Checked against `three@0.187`.

## Install

```bash
npm install three
```

Addons (loaders, controls, postprocessing) live under `three/addons/...`.

## Minimal scene

```js
import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';

const renderer = new THREE.WebGLRenderer({ antialias: true });
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
renderer.setSize(innerWidth, innerHeight);
document.body.appendChild(renderer.domElement);

const scene = new THREE.Scene();
const camera = new THREE.PerspectiveCamera(45, innerWidth / innerHeight, 0.1, 100);
camera.position.set(3, 2, 5);
new OrbitControls(camera, renderer.domElement);

scene.add(new THREE.HemisphereLight(0xffffff, 0x444444, 2));
const mesh = new THREE.Mesh(new THREE.BoxGeometry(), new THREE.MeshStandardMaterial({ color: 0x4f7cff }));
scene.add(mesh);

new GLTFLoader().load('/model.glb', (gltf) => scene.add(gltf.scene));

const clock = new THREE.Clock();
renderer.setAnimationLoop(() => {
  mesh.rotation.y += clock.getDelta();
  renderer.render(scene, camera);
});

addEventListener('resize', () => {
  camera.aspect = innerWidth / innerHeight;
  camera.updateProjectionMatrix();
  renderer.setSize(innerWidth, innerHeight);
});
```

## Rules

- Use `renderer.setAnimationLoop`, not a manual `requestAnimationFrame` loop. It is required for WebXR and the WebGPU renderer.
- Cap pixel ratio at 2. A 3x phone screen renders 2.25x the pixels of 2x for little visible gain.
- Call `.dispose()` on geometries, materials, textures and render targets you remove. three.js does not garbage-collect GPU memory.
- Compress models with `gltf-transform` (Draco or Meshopt) and textures with KTX2. Load them with `DRACOLoader` / `KTX2Loader`.
- For frame-exact video rendering (Remotion, HyperFrames), drive animation from the frame number, never from `Clock` or `Date.now()`.
- `WebGPURenderer` (`three/webgpu`) is async: `await renderer.init()` before the first render. TSL node materials only work there.
- In React, use the `react-three-fiber` skill instead of wiring three.js by hand.
