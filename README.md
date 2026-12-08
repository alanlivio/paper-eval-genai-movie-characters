# Emotion Fidelity Benchmark and Societal Impact of AI-Generated Human Videos

Academic paper repository and accompanying dissemination artifacts for the research paper evaluating the emotional fidelity and societal impacts of Generative AI video avatars, targeting Springer Nature's *Digital Society* (journal 44206).

## Structure

- `paper/` — LaTeX source for the academic manuscript (Springer Nature `sn-jnl` format) and figure assets in `paper/assets/`.
- `slides/` — Presentation slides built with Marp (`slides/slides.md` and `slides/assets/`).
- `docs/` — Project dissemination website built with Zensical.
- `src/` — Source code, ComfyUI workflows, model configurations, and scripts to replicate the benchmark experiments.
- `zensical.toml` — Zensical configuration file at the repository root.

## Usage

Refer to `make help` at [Makefile](Makefile) to inspect all available workflow targets:

- `make help` — Display usage and descriptions for available targets.
- `make deps` — Install project and website dependencies.
- `make test` — Run repository and link integrity tests (`pytest`).
- `make site` — Compile paper, presentation slides, and static website.
- `make latex` — Compile LaTeX manuscript and copy PDF into `docs/assets/pdfs/`.
- `make slides` — Build presentation slides and copy HTML to `docs/slides/`.
- `make serve` — Build and serve the project website locally.
- `make clean` — Clean generated build artifacts.
- `make format` — Format LaTeX sources and Python code.
