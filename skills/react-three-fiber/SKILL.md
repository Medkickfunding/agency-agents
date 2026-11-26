---
name: react-three-fiber
description: Build three.js scenes declaratively in React with @react-three/fiber (R3F) and drei. Use for 3D inside a React, Next.js, or Remotion app, including physics via @react-three/rapier.
---

# React Three Fiber

Repo: https://github.com/pmndrs/react-three-fiber · Docs: https://r3f.docs.pmnd.rs · Checked against `@react-three/fiber@9` (React 19) and `@react-three/drei@10`.

## Install

```bash
npm install three @react-three/fiber @react-three/drei
```

R3F v9 pairs with React 19. Projects still on React 18 need `@react-three/fiber@8` and `drei@9`.

## Minimal scene

```jsx
import { Canvas, useFrame } from '@react-three/fiber';
import { OrbitControls, Environment, useGLTF } from '@react-three/drei';
import { useRef, Suspense } from 'react';

function Spinner() {
  const ref = useRef();
  useFrame((_, delta) => { ref.current.rotation.y += delta; });
  return (
    <mesh ref={ref}>
      <boxGeometry />
      <meshStandardMaterial color="#4f7cff" />
    </mesh>
  );
}

function Model() {
  const { scene } = useGLTF('/model.glb');
  return <primitive object={scene} />;
}

export default function App() {
  return (
    <Canvas camera={{ position: [3, 2, 5], fov: 45 }} dpr={[1, 2]}>
      <Suspense fallback={null}>
        <Environment preset="city" />
        <Spinner />
        <Model />
      </Suspense>
      <OrbitControls />
    </Canvas>
  );
}
```

## Rules

- Mutate refs inside `useFrame`. Never call `setState` per frame; it re-renders the React tree 60 times a second.
- Use the `delta` argument for motion so speed does not depend on refresh rate.
- Wrap anything that loads assets in `<Suspense>`. Preload with `useGLTF.preload('/model.glb')`.
- `npx gltfjsx model.glb --transform` turns a GLB into a typed, compressed JSX component.
- Use `<Instances>` or `<instancedMesh>` past a few hundred identical meshes.
- Set `frameloop="demand"` for mostly static scenes, then call `invalidate()` when something changes.
- Remotion: use `@remotion/three`'s `<ThreeCanvas>` and derive motion from `useCurrentFrame()`, not `useFrame`.
- Physics: `@react-three/rapier` wraps Rapier. See the `rapier-physics` skill.
- Timeline-authored camera moves: see the `theatre-js` skill (`@theatre/r3f`).
