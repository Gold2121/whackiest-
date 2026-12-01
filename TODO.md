# wHACKiest delivery checklist

## Core classification engine
- [x] Inspect staged Git changes and classify actual code diffs using the exact prefixes `whack`, `unbreak`, `polish`, `brainwave`, `experiment`, `blueprint`, `scribble`, `tune`, and `checkpoint`.
- [x] Generate `<prefix>: <description>` suggestions, confidence scores, evidence, and low-confidence review signals without inventing changes.
- [x] Handle empty, ambiguous, and multi-category diffs deterministically.

## Git workflow
- [x] Provide a cross-platform Python pre-commit hook with preview, edit, approve, regenerate, manual override, and graceful AI fallback.
- [x] Provide `python -m whackiest install` for repository-local hook installation.

## README intelligence
- [x] Analyze safe repository files, structure, problem statements, technologies, and category.
- [x] Generate adaptive Markdown for AI/ML, fintech, web application, and developer-tool repositories.
- [x] Preserve useful existing README content and support preview/apply behavior.

## Integrations and reliability
- [x] Support OpenAI, Gemini, and Ollama through a provider abstraction with structured JSON validation and failure fallback.
- [x] Include a reusable GitHub Action and a loop-safe example workflow.
- [x] Exclude secrets, binaries, dependency folders, generated files, and oversized inputs.
- [x] Include tests for classification, ambiguity, README preservation, missing keys, provider failures, and hook installation.

## Dashboard
- [x] Connect Overview, Commit Intelligence, README Intelligence, and Settings views to working FastAPI endpoints.
- [x] Keep API keys server-side and expose no secrets to the browser.
- [x] Make the dashboard responsive, dark, readable, and review-oriented.
