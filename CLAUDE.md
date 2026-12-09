# Project guide for Claude

## What this is
<One or two sentences: what the project does and who it is for.>

## Stack
- Python 3.12, managed with uv (never use pip directly)
- Source in `src/app/`, tests in `tests/`
- ruff (lint + format), mypy (strict), pytest

## Commands (always use these, never improvise)
- `make setup`     install dependencies
- `make test`      run the test suite
- `make lint`      ruff lint + format check
- `make typecheck` mypy strict
- `make check`     everything above; must pass before you say a task is done
- `make format`    auto-fix formatting and safe lint issues

## How to work
0. Start every task on a new branch from an up-to-date main:
   `git switch main && git pull && git switch -c <type>/<short-description>`
   where type is feat, fix, refactor, test, docs or chore (e.g. `feat/csv-export`).
   Never commit directly to main.
1. For anything beyond a trivial change, propose a plan first and wait for approval.
2. Write or update tests before implementing. Every bug fix gets a regression test.
3. Run `make check` and fix every failure before declaring the task complete.
4. Keep changes small and focused on the task. No drive-by refactors.
5. If the spec is ambiguous, ask instead of guessing.

## Conventions
- Type hints on every function signature; no `Any` unless unavoidable (comment why).
- Small, pure functions where possible; side effects (I/O, network) at the edges.
- Use `pathlib`, f-strings, dataclasses or pydantic models for structured data.
- Errors: raise specific exceptions; never bare `except:`.
- Add dependencies with `uv add <pkg>` (or `uv add --dev <pkg>`), never by editing the lock file.

## Never
- Never commit secrets or read `.env` files.
- Never push, force-push, or rewrite git history.
- Never disable a lint rule, type check, or test to make `make check` pass.
- Never delete or skip failing tests without asking.
- Never commit to, merge into, or rebase main.
