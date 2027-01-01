---
name: pre-pr-review
description: Review a finished change with fresh agents before opening a PR. Use when implementation is done and verified, right before pushing a PR.
---

1. Collect the task (the feature's `intent.md`, `spec.md` and `plan.md`, or the bug report) and the diff against `main`.
2. Spawn the `reviewer` agent with the task and the diff. It reports findings against `REVIEW.md`.
3. Spawn the `finding-validator` agent with the findings. It checks each one against the actual code and marks it confirmed or rejected.
4. Fix the confirmed findings and re-run `/verify`. List the rejected ones with the reason. One round is enough; don't loop.
5. Open the PR with how it was tested, the check output, and the review outcome. Leave the merge to a human.
