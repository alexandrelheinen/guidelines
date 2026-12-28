---
name: chore-pipeline
description: Execute a scoped maintenance, tooling, dependency, or documentation chore with local verification and PR review. Use for housekeeping tasks that do not change product behavior.
---

# Chore pipeline

Run a lightweight, disciplined loop for maintenance and tooling changes that preserve existing behavior.

## Pipeline steps

| Step | Skill or action | Human gate |
|---|---|---|
| 0. Sync | [branch-sync](../branch-sync/SKILL.md) | None |
| 1. Scoped change | Apply the minimal maintenance change; run [prose-review](../prose-review/SKILL.md) if Markdown or docs changed | None |
| 2. Verify | [verify-local](../verify-local/SKILL.md) | None |
| 3. PR & Review | [open-pr](../open-pr/SKILL.md), then [review-diff](../review-diff/SKILL.md) | **Human review and merge** |

## Rules

- Escalate to [v-cycle-pipeline](../v-cycle-pipeline/SKILL.md) if the task changes public interfaces, runtime behavior, or architecture.
- Stop once the PR is open with green CI and evidence; never merge.

## Authoritative references

- [workflow/integration.md](../../workflow/integration.md#when-the-cycle-applies)
- [workflow/branching.md](../../workflow/branching.md)
- [workflow/review.md](../../workflow/review.md)
