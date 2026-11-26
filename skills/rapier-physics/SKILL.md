---
name: rapier-physics
description: Run fast, deterministic 2D/3D physics with Rapier (Rust compiled to WASM), in plain JS or React Three Fiber via @react-three/rapier. Use for 3D physics in three.js scenes or when Matter.js is too slow.
---

# Rapier

Repo: https://github.com/dimforge/rapier · JS docs: https://rapier.rs/docs/user_guides/javascript/getting_started_js · Checked against `@dimforge/rapier3d-compat@0.21` and `@react-three/rapier@2`.

## Install

```bash
npm install @dimforge/rapier3d-compat     # 3D, WASM inlined (no bundler config)
npm install @dimforge/rapier2d-compat     # 2D
npm install @react-three/rapier           # R3F bindings
```

## Plain JS

```js
import RAPIER from '@dimforge/rapier3d-compat';
await RAPIER.init();

const world = new RAPIER.World({ x: 0, y: -9.81, z: 0 });
world.createCollider(RAPIER.ColliderDesc.cuboid(10, 0.1, 10));

const body = world.createRigidBody(RAPIER.RigidBodyDesc.dynamic().setTranslation(0, 5, 0));
world.createCollider(RAPIER.ColliderDesc.ball(0.5).setRestitution(0.7), body);

function tick() {
  world.step();
  const p = body.translation();
  mesh.position.set(p.x, p.y, p.z);
  mesh.quaternion.copy(body.rotation());
  requestAnimationFrame(tick);
}
tick();
```

## React Three Fiber

```jsx
import { Physics, RigidBody, CuboidCollider } from '@react-three/rapier';

<Canvas>
  <Suspense>
    <Physics gravity={[0, -9.81, 0]}>
      <RigidBody colliders="ball" restitution={0.7} position={[0, 5, 0]}>
        <mesh><sphereGeometry args={[0.5]} /><meshStandardMaterial /></mesh>
      </RigidBody>
      <CuboidCollider args={[10, 0.1, 10]} />
    </Physics>
  </Suspense>
</Canvas>
```

## Rules

- `await RAPIER.init()` before creating anything. `@react-three/rapier` does this inside `<Physics>`, which is why it needs `<Suspense>`.
- Use the `-compat` packages unless the bundler is set up to load `.wasm` files.
- `world.step()` advances one fixed timestep (1/60 s by default). Set `world.timestep` to match a video's fps for frame-exact renders.
- Rapier is deterministic across runs on the same platform. Matter.js is not, so prefer Rapier when a simulation must replay identically.
- Use `colliders="hull"` or `"trimesh"` on RigidBody for imported meshes; `trimesh` only for static bodies.
- `<Physics debug>` draws collider outlines.
