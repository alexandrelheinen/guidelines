---
name: spec-pipeline
description: Author and submit a specification-only pull request for human approval before implementation starts. Use when landing a standalone spec or RFC.
---

# Spec pipeline

Deliver a clean, linted specification for human approval at Gate 1 without mixing implementation code into the pull request.

## Pipeline steps

| Step | Skill or action | Human gate |
|---|---|---|
| 0. Sync | [branch-sync](../branch-sync/SKILL.md) | None |
| 1. Spec | [sdd-spec](../sdd-spec/SKILL.md) | None |
| 2. Prose check | [prose-review](../prose-review/SKILL.md) | None |
| 3. Submit | [open-pr](../open-pr/SKILL.md) | **Gate 1 - Spec approval and merge** |

## Rules

- Keep the pull request strictly limited to specification and documentation files.
- Do not start implementation until a human approves the specification, per [workflow/sdd.md](../../workflow/sdd.md#gating-rule).

## Authoritative references

- [workflow/sdd.md](../../workflow/sdd.md)
- [workflow/integration.md](../../workflow/integration.md#three-review-gates)
- [templates/spec.md](../../templates/spec.md)
