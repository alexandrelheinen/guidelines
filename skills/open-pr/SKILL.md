---
name: open-pr
description: Package atomic Conventional Commits and open a pull request with verified evidence. Use after local validation passes and the branch is rebased onto main.
---

# Open PR

Deliver a clean, reviewable commit series and a complete pull request without merging it.

## Preconditions

- Branch is rebased onto the latest `origin/main` via [branch-sync](../branch-sync/SKILL.md).
- Local validation passed via [verify-local](../verify-local/SKILL.md).

## Procedure

1. Inspect `git status` and `git diff` to confirm the diff is scoped to the task and contains no secrets or stray files.
2. Organize commits as an atomic, reviewable series using Conventional Commits, following [workflow/commits.md](../../workflow/commits.md).
3. Push the branch to `origin`.
4. Open the pull request against `main` using [templates/pr.md](../../templates/pr.md):
   - Link the originating issue and specification.
   - Mirror the spec acceptance criteria checklist and check only verified items.
   - Attach real execution evidence scaled to the change's tier from [skills/blocks/evidence-tiers.md](../blocks/evidence-tiers.md).
5. Confirm CI checks start and pass on the merge result with `main`.

## Human gate

Stop once the pull request is open, CI is green, and evidence is attached. Never merge a pull request unless the maintainer explicitly asks in the active task, per [workflow/review.md](../../workflow/review.md#human-only-merge).

## Deliverables

- Pushed branch, atomic commit history, and open pull request URL with verified evidence.

## Authoritative references

- [workflow/commits.md](../../workflow/commits.md)
- [templates/pr.md](../../templates/pr.md)
- [workflow/review.md](../../workflow/review.md)
- [agents/claude.md](../../agents/claude.md)
- [skills/blocks/evidence-tiers.md](../blocks/evidence-tiers.md)
