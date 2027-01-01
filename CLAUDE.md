# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Status

The stack is not chosen yet. Ask before picking a language, framework or database, and record the decision in an `intent/` folder, because later stages read it from there.

## Commands

- `bash scripts/check.sh` is the single gate: CI, the Stop hook and the `verify` skill all run it. It detects the project's tooling (package.json, pyproject.toml), so once a stack exists its lint, typecheck and test scripts run automatically. When you add a new kind of check, add it there so all three gates pick it up.
- Single test: not defined until the stack exists. Add the command here when it does.

## How work flows

Each stage commits an artifact to git, and the next stage starts by reading it: `intent/<feature>/intent.md` → `spec.md` → `plan.md` → code and tests → PR reviewed against `REVIEW.md`. The skills `/intent`, `/spec`, `/plan`, `/fix-bug` and `/pre-pr-review` carry each procedure. The commit chain is the audit trail, so when the implementation drifts from `plan.md`, update `plan.md` in the same commit.

Acceptance tests in `tests/acceptance/` are written and reviewed before the code they cover. When one fails, fix the code, not the test, because those tests define "done".

## Guardrails

`.claude/settings.json` denies reading `.env` files, destructive git commands, merging PRs, and editing the hooks, settings and `scripts/check.sh`. Changes to those files are made by a human, because they are what keeps the checks honest.

The Stop hook runs `scripts/check.sh` in cloud sessions only (it runs outside the sandbox). Locally, set `CLAUDE_STOP_CHECKS=1` to opt in.

## Things Claude gets wrong

Add each correction here the second time the same mistake happens, with the reason.
