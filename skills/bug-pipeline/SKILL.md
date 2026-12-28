---
name: bug-pipeline
description: Fix a bug with a failing reproduction test first, then minimal fix, local validation, PR, and review. Use for defect fixes whose scope does not require a full feature spec.
---

# Bug pipeline

Run the bug-fix variant of the V-cycle: reproduce with a failing regression test before changing production code.

## Pipeline steps

| Step | Skill or action | Human gate |
|---|---|---|
| 0. Sync | [branch-sync](../branch-sync/SKILL.md) | None |
| 1. Reproduce | Confirm cause against [templates/issue/bug.md](../../templates/issue/bug.md); write a short contract in the issue if the cause is uncertain | Optional if scope expands |
| 2. Regression test & fix | [tdd-cycle](../tdd-cycle/SKILL.md) starting with a failing regression test | None |
| 3. Verify | [verify-local](../verify-local/SKILL.md) | None |
| 4. PR & Review | [open-pr](../open-pr/SKILL.md), then [review-diff](../review-diff/SKILL.md) | **Human review and merge** |

## Rules

- Escalate to [v-cycle-pipeline](../v-cycle-pipeline/SKILL.md) if fixing the bug requires changing architecture, public usage, or several modules, per [workflow/integration.md](../../workflow/integration.md#when-the-cycle-applies).
- Stop after opening the PR with green CI and reproduction/fix evidence; never merge.

## Authoritative references

- [workflow/integration.md](../../workflow/integration.md#when-the-cycle-applies)
- [workflow/tdd.md](../../workflow/tdd.md)
- [templates/issue/bug.md](../../templates/issue/bug.md)
- [workflow/review.md](../../workflow/review.md)
