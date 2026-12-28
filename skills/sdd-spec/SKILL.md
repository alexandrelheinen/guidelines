---
name: sdd-spec
description: Draft or refine a specification and acceptance criteria before writing code. Use when starting a new feature, architecture change, usage change, or new module.
---

# SDD spec

Produce a testable specification and traceability contract before implementation begins.

## Preconditions

- Confirm whether the change requires the full V-cycle or only a short issue contract, following [workflow/sdd.md](../../workflow/sdd.md#applicability).
- Check the consuming project's spec layout (`docs/` by default, or the toolkit path declared in the project's `AGENTS.md`).

## Procedure

1. Open or update the originating issue as the working contract using [templates/issue/feature.md](../../templates/issue/feature.md).
2. Draft the specification using [templates/spec.md](../../templates/spec.md) and include every required section in [workflow/sdd.md](../../workflow/sdd.md#required-elements-of-a-spec).
3. Write numbered, testable acceptance criteria with project-consistent traceability ids (`FR-<DOMAIN>-<NN>` or `AC-<AREA>-<NN>`), per [workflow/sdd.md](../../workflow/sdd.md#traceability-ids).
4. Record boundary and edge-case behaviors, constraints, design notes, and open questions.
5. Run [prose-review](../prose-review/SKILL.md) on the specification text.

## Human gate

Stop after delivering the specification. A human must approve the spec gate before the plan is treated as settled or implementation begins, per [workflow/sdd.md](../../workflow/sdd.md#three-review-gates).

## Deliverables

- Linked issue contract and specification document with traceability ids ready for human review.

## Authoritative references

- [workflow/sdd.md](../../workflow/sdd.md)
- [templates/spec.md](../../templates/spec.md)
- [templates/issue/feature.md](../../templates/issue/feature.md)
