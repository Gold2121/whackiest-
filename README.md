# wHACKiest

> Make every commit count. Make every repository unique.

wHACKiest is an AI-assisted developer tool that reads the evidence in a repository before suggesting a commit message or a README update. It is designed to be useful locally without an API key, while keeping optional OpenAI, Gemini, and Ollama integrations behind a provider abstraction.

## What is included

The Python core sanitizes staged diffs, excludes secrets and generated folders, scores intent against the exact wHACKiest convention, and returns a confidence score plus evidence. The interactive pre-commit hook always asks for approval and supports editing or cancelling. The README engine detects a project category, technology signals, and missing documentation without inventing metrics or features. The FastAPI service and React dashboard expose these workflows in a review-oriented dark interface. A reusable composite action and loop-safe workflow example live under `action/` and `.github/`.

## Quick start

```bash
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\\Scripts\\activate
pip install -e .
cp .env.example .env
python -m whackiest install
uvicorn backend.main:app --reload --port 8000
```

The dashboard can be run separately with `cd frontend && npm install && npm run dev`. Set `VITE_API_URL=http://localhost:8000` if the API is not on the default origin. For a single container deployment, use `docker compose up --build`; the FastAPI app serves the built dashboard on port 3000.

## Commit workflow

After staging changes, run a normal `git commit`. The hook analyzes the staged diff and prints a message such as `whack: add google login`, along with evidence and confidence. Press `Y` to accept, `e` to edit, `r` to cancel and regenerate on a later attempt, or `n` to cancel. No automatic commit is ever created by wHACKiest.

The supported prefixes are `whack` for features, `unbreak` for bug fixes, `polish` for UI/UX, `brainwave` for AI/ML, `experiment` for prototypes, `blueprint` for architecture/refactoring, `scribble` for documentation, `tune` for performance, and `checkpoint` for tests and validation.

## README workflow

Preview a tailored README without changing files:

```bash
python -m whackiest readme --root .
```

Apply only after reviewing the output:

```bash
python -m whackiest readme --root . --apply
```

Existing README text is preserved under an `Existing documentation` section. Uncertain sections are marked for human detail instead of being hallucinated.

## AI providers

Set `WHACKIEST_AI_PROVIDER` to `heuristic`, `openai`, `gemini`, or `ollama`. The OpenAI adapter uses `OPENAI_API_KEY` and `WHACKIEST_AI_MODEL`. Gemini and Ollama adapters are structured extension points and safely fall back to the heuristic engine when credentials or a provider are unavailable. Secrets are read server-side only and never returned to the frontend.

## GitHub Actions

Copy the sample workflow at `.github/workflows/whackiest.yml` and expose `OPENAI_API_KEY` through GitHub Secrets when desired. The workflow ignores README-only pushes and excludes the GitHub bot, preventing infinite loops. Keep `apply: false` for preview-only pull requests and use `apply: true` on trusted pushes after reviewing the generated behavior.

## Security notes

Repository content is treated as untrusted input. Diff analysis strips sensitive paths, binaries, dependency folders, and oversized content. The tool never executes repository code, never exposes API keys in browser code, validates generated result shapes with Pydantic, and requires explicit approval for commits and README writes.

## Development

```bash
pytest
npm --prefix frontend install
npm --prefix frontend run build
```

The layout is intentionally modular: `core/` contains the reusable intelligence, `backend/` contains the API, `whackiest/` contains the CLI and hook, `frontend/` contains the dashboard, and `action/` contains the GitHub integration.
