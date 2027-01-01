---
name: spec
description: Turn an accepted intent/<feature>/intent.md into spec.md. Use when an intent is accepted and the next step is deciding what exactly to build.
---

1. Read `intent/<feature>/intent.md`. Stop if its status is not `accepted`.
2. Write `intent/<feature>/spec.md` from `intent/_templates/spec.md`: behaviour, acceptance criteria written as checkable statements, data and API shapes, and out-of-scope items.
3. Flag areas of concern (security, privacy, accessibility, anything touching user data or the AI integration) and any conflicts between requirements. Don't resolve contested points yourself; list them for the person.
4. The product owner reviews the spec but doesn't have to write it. After they accept it, set `Status: accepted` and commit it (`spec: <feature>`).
