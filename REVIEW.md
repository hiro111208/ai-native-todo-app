# Review policy

Used by the `reviewer` agent and by anyone reviewing a PR here.

## What counts as Important

A change is Important when it can cause any of these:
- wrong behaviour against the feature's `spec.md` acceptance criteria, or a diff that doesn't match `plan.md` without `plan.md` being updated
- lost or corrupted user data (todos, accounts), or one user seeing another's data
- a security problem: missing auth or input validation, secrets in code or logs, unsanitised input reaching a prompt, query or page
- AI features that send user data to a model without it being needed, or that act on model output without validating it
- a crash, hang or unhandled error on a path users hit

Everything else is a Nit.

## Rules

- Every finding cites a file and line, and describes the concrete scenario that breaks.
- Skip what CI already checks (formatting, lint, types, failing tests).
- Skip generated and vendored files.
- Give at most five nits per review. Without a cap, reviews turn into endless nit fixing.
- Three passes: bugs, then security, then compliance with `spec.md` and `plan.md`.
