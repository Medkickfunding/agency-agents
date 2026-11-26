# Motion, Video and 3D Skill Pack

Claude Code skills for making product videos, motion graphics, 3D scenes and creative-coding visuals. Install everything with:

```bash
./scripts/install-skills.sh            # into ~/.claude/skills
./scripts/install-skills.sh --list     # see what's included
```

Restart Claude Code afterwards so it picks up the new skills.

## Local skills (in this folder)

Written for this repo. Each one covers install, a working example and the mistakes that break renders.

| Skill | Library |
|---|---|
| `three-js` | [mrdoob/three.js](https://github.com/mrdoob/three.js) |
| `react-three-fiber` | [pmndrs/react-three-fiber](https://github.com/pmndrs/react-three-fiber) |
| `theatre-js` | [theatre-js/theatre](https://github.com/theatre-js/theatre) |
| `anime-js` | [juliangarnier/anime](https://github.com/juliangarnier/anime) |
| `motion-canvas` | [motion-canvas/motion-canvas](https://github.com/motion-canvas/motion-canvas) |
| `manim` | [ManimCommunity/manim](https://github.com/ManimCommunity/manim) |
| `lottie-web` | [airbnb/lottie-web](https://github.com/airbnb/lottie-web) |
| `motion` | [motiondivision/motion](https://github.com/motiondivision/motion) |
| `matter-js` | [liabru/matter-js](https://github.com/liabru/matter-js) |
| `rapier-physics` | [dimforge/rapier](https://github.com/dimforge/rapier) |
| `tsparticles` | [tsparticles/tsparticles](https://github.com/tsparticles/tsparticles) |
| `p5-js` | [processing/p5.js](https://github.com/processing/p5.js) |
| `ffmpeg` | [FFmpeg/FFmpeg](https://github.com/FFmpeg/FFmpeg) |
| `blender-mcp` | [ahujasid/blender-mcp](https://github.com/ahujasid/blender-mcp) |

## Upstream skills (fetched by the installer)

Listed in `upstream.tsv` and cloned at a pinned commit, so this repo does not carry copies of other people's code. Pass `--latest` to take each repo's current HEAD instead.

| Source | Skills |
|---|---|
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | 9: hyperframes, hyperframes-cli, hyperframes-registry, media-use, figma, remotion-to-hyperframes, reverse-any-video, slideshow, style-sampling |
| [greensock/gsap-skills](https://github.com/greensock/gsap-skills) | 8: gsap-core, gsap-timeline, gsap-scrolltrigger, gsap-plugins, gsap-react, gsap-frameworks, gsap-performance, gsap-utils |
| [Vincentwei1021/video-shotcraft](https://github.com/Vincentwei1021/video-shotcraft) | 1: video-shotcraft (about 57 MB with its templates and demos) |
| [remotion-dev/skills](https://github.com/remotion-dev/skills) | 14: remotion-best-practices, remotion-create, remotion-render, remotion-captions and 10 more |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | 1: impeccable |
| [anthropics/skills](https://github.com/anthropics/skills) | 19: frontend-design, canvas-design, algorithmic-art, skill-creator, docx, pdf, pptx, xlsx and 11 more |

## Blender

The `blender-mcp` skill only teaches Claude how to use the tools. The tools come from an MCP server that talks to a running Blender, so on the machine with Blender run:

```bash
uvx mcp-for-blender setup
```

## Updating pins

Edit the commit column in `upstream.tsv`, or run `./scripts/install-skills.sh --latest --force` to test HEAD before bumping.
