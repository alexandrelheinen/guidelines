---
name: sdd-tdd-workflow
description: Classify a development activity and route it to the matching SDD and TDD pipeline while keeping every human gate. Use when starting any development task and the pipeline is not already chosen.
---

# SDD and TDD workflow

General entry point for applying SDD and TDD to any development activity. Classify the work, route it to one composite pipeline, and keep the shared invariants on every route.

## Procedure

1. Classify the incoming development activity. Check applicability and rigor level in [workflow/sdd.md](../../workflow/sdd.md#applicability) and [workflow/sdd.md](../../workflow/sdd.md#rigor-levels), and module criticality with [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md).
2. Route to the matching composite pipeline:
   - New feature, architecture change, usage change, or new module: [v-cycle-pipeline](../v-cycle-pipeline/SKILL.md)
   - Defect fix: [bug-pipeline](../bug-pipeline/SKILL.md)
   - Standalone specification or RFC: [spec-pipeline](../spec-pipeline/SKILL.md)
   - Investigation or ADR: [investigation-pipeline](../investigation-pipeline/SKILL.md)
   - Scoped maintenance, tooling, dependency, or docs chore: [chore-pipeline](../chore-pipeline/SKILL.md)
3. Enforce these invariants on every route:
   - Keep the issue as the working contract, per [workflow/sdd.md](../../workflow/sdd.md#the-issue-is-the-working-contract).
   - Agree seams before writing tests, per [workflow/tdd.md](../../workflow/tdd.md#seams).
   - Keep the three human gates, per [workflow/integration.md](../../workflow/integration.md#three-review-gates). No skill waives them.
   - Run [defensive-review](../defensive-review/SKILL.md) or [robotics-review](../robotics-review/SKILL.md) when the change touches `C1`/`C2` or robotics modules.
   - Run the single unified validation script through [verify-local](../verify-local/SKILL.md).
   - Attach real evidence only, per [agents/claude.md](../../agents/claude.md#no-fabricated-evidence).
   - Leave merge to a human, per [workflow/review.md](../../workflow/review.md#human-only-merge).

## Human gates

Stop at every gate required by the chosen pipeline. Routing a task is never permission to skip a spec, plan, or code-review gate, per [workflow/sdd.md](../../workflow/sdd.md#gating-rule).

## Deliverables

- Named pipeline for the activity, with applicability, rigor level, and criticality recorded, started under that pipeline's own gates.

## Authoritative references

- [workflow/sdd.md](../../workflow/sdd.md)
- [workflow/tdd.md](../../workflow/tdd.md)
- [workflow/integration.md](../../workflow/integration.md)
- [workflow/review.md](../../workflow/review.md)
- [agents/claude.md](../../agents/claude.md#no-fabricated-evidence)
- [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md)
