---
name: fix-bug
description: Fix a reported bug test-first. Use for any bug report, failing behaviour or incident follow-up.
---

1. Write a test that reproduces the bug. Run it and confirm it fails for the reason in the report, not some other reason.
2. Commit the failing test on its own (`test: reproduce <bug>`), so the commit history shows it failed before the fix.
3. Fix the code without editing that test. If the test itself turns out to be wrong, stop and say so instead of changing it.
4. Run `/verify`. If the bug came from a gap an acceptance test should have caught, say which.
