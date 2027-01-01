---
name: intent
description: Turn an idea, ticket or incident into intent/<feature>/intent.md. Use when someone describes a feature, problem or change they want, before any spec or code exists.
---

1. Pick a short kebab-case feature name and create `intent/<feature>/intent.md` from `intent/_templates/intent.md`.
2. Fill it from what the person said. Describe the problem and the outcome, not the solution. Put anything you had to guess under "Open questions" instead of deciding it.
3. Show it to the person and ask them to correct it. The product owner owns this file; Claude drafts it.
4. Once they accept it, set `Status: accepted` and commit it alone (`intent: <feature>`). Accepting it is what starts `/spec`.
