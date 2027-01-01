---
name: verify
description: Prove a change works before reporting it done. Use after implementing or fixing anything, and before opening a PR.
---

1. Run `bash scripts/check.sh` and include its full output in your report. If it fails, fix the code, not the check.
2. Exercise the part you changed the way a user would, not just through unit tests. Once the app exists, replace this line with the exact install, start and test-data commands, written so they work from a fresh clone.
3. Try one thing that should fail (bad input, unauthorized call) and show that it does.
4. Report what you ran and what you saw: command output, or a screenshot for UI changes. Say plainly if a step was skipped and why.
