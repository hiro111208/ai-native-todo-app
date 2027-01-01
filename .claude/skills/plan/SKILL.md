---
name: plan
description: Turn an accepted spec into plan.md and failing acceptance tests. Use when a spec is accepted and implementation is about to start.
---

1. Read `intent.md` and `spec.md` for the feature. Stop if the spec is not accepted.
2. Write `intent/<feature>/plan.md` from `intent/_templates/plan.md`: files that change, order of work, risks, and the proof (which tests show it works).
3. Challenge the plan before showing it: what could this break, which step is riskiest, what approach was rejected and why. Put the answers under Risks.
4. Write the acceptance tests in `tests/acceptance/` from the spec's acceptance criteria, testing from the outside like a user. Prefer end-to-end, property-based or differential tests, which are harder to satisfy by accident.
5. Run them, show which fail today and why, then stop for review. Don't write implementation code in this step.
6. After approval, commit `plan.md` and the tests together (`plan: <feature>`).
