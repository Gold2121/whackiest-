# wHACKiest implementation plan

## Scope and approach

wHACKiest will be a reusable Python package with a FastAPI service and a React/Vite dashboard. The core path is intentionally useful without credentials: staged diffs are sanitized, scored against the wHACKiest convention, and turned into a reviewable commit suggestion. AI providers are optional adapters selected by configuration; provider failures fall back to deterministic analysis rather than blocking the developer.

README intelligence will inspect safe repository metadata, detect project category and technologies, preserve existing README content, and generate a tailored Markdown draft. The CLI exposes preview/apply flows, while the GitHub Action runs in a loop-safe, opt-in workflow.

## Project structure

- `core/`: classification, diff sanitization, README analysis, provider abstraction, and Git helpers.
- `backend/`: FastAPI endpoints for commit analysis, README generation, and settings/history.
- `frontend/`: responsive React dashboard with Overview, Commit Intelligence, README Intelligence, and Settings views.
- `action/`: reusable GitHub Action metadata and entrypoint.
- `whackiest/`: installable CLI and pre-commit hook entrypoints.
- `tests/`: unit coverage for the engine, README preservation, fallback behavior, and hook installation.

## Design

Three possible directions: terminal-luxe observability console (0.06); neon hackathon cockpit (0.08); editorial developer notebook (0.04). Chosen: **terminal-luxe observability console**.

- Design movement: dark developer tooling with restrained emerald signal colors and amber attention states.
- Core principles: high information density, calm hierarchy, visible confidence, and reversible actions.
- Color philosophy: near-black graphite lets code and evidence lead; mint marks healthy automation; amber flags review; violet identifies AI-assisted context.
- Layout paradigm: a left rail for navigation and a wide evidence canvas with an asymmetric hero/status band rather than centered cards.
- Signature elements: scanline grid texture, compact monospace evidence labels, and glowing confidence meters.
- Interaction philosophy: every automated result exposes its evidence and an explicit approval/edit path.
- Animation: short 160–220ms transitions, restrained hover lift, and a slow pulse only on live/processing indicators.
- Typography: Inter for UI, IBM Plex Mono for code and metadata.
- Brand essence: “Make every commit count” for teams that want intelligent Git hygiene without losing control; precise, trustworthy, kinetic.
- Brand voice: direct and evidence-led. Example lines: “Your diff has a story.” “Review the signal before it ships.”
- Wordmark: lowercase `wHACKiest` with a bracketed `>` cursor mark.
- Signature brand color: electric mint `#9cffc7`.
