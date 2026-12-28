---
name: investigation-pipeline
description: Run an investigation whose deliverable is a durable decision record in docs/decisions.md, with an accepted plan before the record is drafted and no implementation code. Use when a task asks to investigate options and record an ADR.
---

# Investigation pipeline

Chain the atomic skills for an investigation whose deliverable is a durable decision in `docs/decisions.md`, plus optional minimal cross-links, without implementation code. See [workflow/sdd.md](../../workflow/sdd.md#where-specs-live) for the role of that decision log.

## Pipeline steps

| Step | Skill or action | Human gate |
|---|---|---|
| 0. Sync | [branch-sync](../branch-sync/SKILL.md) | None |
| 1. Contract and reading | Record the investigation question, scope, and sources read on the originating issue | None |
| 2. Investigation plan | [plan-gate](../plan-gate/SKILL.md) | **Gate 2 - Plan approval** |
| 3. Decision record | Draft the ADR in `docs/decisions.md`, add only the minimal cross-links the decision needs, then run [prose-review](../prose-review/SKILL.md) | None |
| 4. Verify | [verify-local](../verify-local/SKILL.md), when the project validation entrypoint covers documentation | None |
| 5. PR and review | [open-pr](../open-pr/SKILL.md), then [review-diff](../review-diff/SKILL.md) | **Gate 3 - Code review and human-only merge** |

## Rules

- Do not draft the ADR before a human accepts the investigation plan at Gate 2.
- Do not add implementation code. When the investigation concludes that code must change, stop and route that follow-up through [sdd-tdd-workflow](../sdd-tdd-workflow/SKILL.md).
- Keep the pull request limited to the decision record and its minimal cross-links.
- Stop once the pull request is open with green CI and evidence. Never merge, per [workflow/review.md](../../workflow/review.md#human-only-merge).

## Authoritative references

- [workflow/sdd.md](../../workflow/sdd.md#where-specs-live)
- [workflow/sdd.md](../../workflow/sdd.md#the-issue-is-the-working-contract)
- [workflow/integration.md](../../workflow/integration.md#three-review-gates)
- [workflow/review.md](../../workflow/review.md#human-only-merge)
