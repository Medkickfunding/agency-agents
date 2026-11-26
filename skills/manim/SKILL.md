---
name: manim
description: Render mathematical and technical animations with Manim Community Edition (Python). Use for equation derivations, graphs, geometric proofs and 3Blue1Brown-style explainers rendered to MP4.
---

# Manim (Community Edition)

Repo: https://github.com/ManimCommunity/manim · Docs: https://docs.manim.community · Checked against `manim==0.22`.

## Install

```bash
uv tool install manim        # or: pip install manim
# system deps: ffmpeg is bundled via PyAV; LaTeX (texlive / MacTeX) only for MathTex/Tex
```

On Debian/Ubuntu also: `apt install libcairo2-dev libpango1.0-dev`.

## Scene

```python
from manim import *

class Pythagoras(Scene):
    def construct(self):
        tri = Polygon(ORIGIN, RIGHT * 3, UP * 4, color=BLUE)
        eq = MathTex("a^2", "+", "b^2", "=", "c^2").to_edge(UP)

        self.play(Create(tri))
        self.play(Write(eq))
        self.play(eq[4].animate.set_color(YELLOW), run_time=0.5)
        self.play(Transform(tri, Circle(radius=2)))
        self.wait()
```

```bash
manim -pql scene.py Pythagoras    # preview, low quality
manim -qh scene.py Pythagoras     # 1080p60
manim -qk --format=gif scene.py Pythagoras
```

## Rules

- This is Manim Community (`manim`), not 3b1b's `manimgl`. Their APIs differ; do not mix imports or tutorials.
- `.animate` turns any method call into an animation: `self.play(sq.animate.shift(RIGHT).scale(2))`.
- Split `MathTex` into substrings (as above) so you can color or move individual terms.
- `ValueTracker` plus `always_redraw(lambda: ...)` makes objects follow a changing value.
- Use `Text` for plain text and `MathTex` only for math, since every `MathTex` call runs LaTeX.
- Output lands in `media/videos/<file>/<quality>/`. Set `config.background_color` or `-c` for non-black backgrounds.
