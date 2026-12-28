---
name: v-cycle-pipeline
description: Run the full SDD + TDD V-cycle for a new feature, architecture change, usage change, or new module, pausing at all three human review gates. Use for non-trivial feature work.
---

# V-cycle pipeline

Chain the atomic skills through the complete six-step V-cycle defined in [workflow/integration.md](../../workflow/integration.md).

## Pipeline steps

| Step | Skill or action | Human gate |
|---|---|---|
| 0. Sync | [branch-sync](../branch-sync/SKILL.md) | None |
| 1. Document | [sdd-spec](../sdd-spec/SKILL.md) | **Gate 1 - Spec approval** |
| 2. Architecture | Draft interfaces and test plan in the issue/spec | **Gate 2 - Plan approval** |
| 3. Implement | [tdd-cycle](../tdd-cycle/SKILL.md) | None |
| 4. Verify | [verify-local](../verify-local/SKILL.md) | None |
| 5. PR & Review | [open-pr](../open-pr/SKILL.md), then [review-diff](../review-diff/SKILL.md) | **Gate 3 - Code review and merge** |

## Rules

- Pause after steps 1 and 2 until a human approves the spec and plan, per [workflow/integration.md](../../workflow/integration.md#three-review-gates).
- Add [defensive-review](../defensive-review/SKILL.md) or [robotics-review](../robotics-review/SKILL.md) in step 5 when the diff touches `C1`/`C2` or robotics modules.
- Stop at step 5 with green CI and attached evidence; never merge.

## Authoritative references

- [workflow/integration.md](../../workflow/integration.md)
- [workflow/sdd.md](../../workflow/sdd.md)
- [workflow/tdd.md](../../workflow/tdd.md)
- [workflow/review.md](../../workflow/review.md)
