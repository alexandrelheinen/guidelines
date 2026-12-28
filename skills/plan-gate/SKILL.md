---
name: plan-gate
description: Draft the architecture, interfaces, and test plan on the originating issue, then stop for human plan approval. Use when a change reaches V-cycle step 2, or when an investigation needs an accepted plan before a decision record is written.
---

# Plan gate

Record the plan for V-cycle step 2 on the originating issue and stop at Gate 2 until a human approves it, per [workflow/integration.md](../../workflow/integration.md#three-review-gates).

## Preconditions

- Gate 1 is approved, or a short bug or investigation contract is already recorded on the issue, per [workflow/sdd.md](../../workflow/sdd.md#applicability).
- The originating issue is identified, because a plan that lives only in a chat is not part of the contract, per [workflow/sdd.md](../../workflow/sdd.md#the-issue-is-the-working-contract).

## Procedure

1. Confirm that the spec gate is approved, or that the short bug or investigation contract exists on the issue.
2. Agree the observable testing seams before any test is written, naming the public boundaries under test, per [workflow/tdd.md](../../workflow/tdd.md#seams).
3. Draft the interfaces, the test and verification plan, and the list of affected modules with their criticality level, using [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md).
4. Write that plan directly on the originating issue so the issue remains the working contract, per [workflow/sdd.md](../../workflow/sdd.md#the-issue-is-the-working-contract).
5. Run [prose-review](../prose-review/SKILL.md) on the plan text.

## Human gate

Hard-stop at Gate 2. Do not start implementation, and do not draft a decision record for an investigation, until a human approves the plan, per [workflow/sdd.md](../../workflow/sdd.md#three-review-gates). No skill may waive this gate, per [workflow/sdd.md](../../workflow/sdd.md#gating-rule).

## Deliverables

- Plan recorded on the originating issue, with agreed seams, interfaces, verification plan, and module criticality, awaiting human approval.

## Authoritative references

- [workflow/integration.md](../../workflow/integration.md#three-review-gates)
- [workflow/sdd.md](../../workflow/sdd.md#the-issue-is-the-working-contract)
- [workflow/tdd.md](../../workflow/tdd.md#seams)
- [workflow/criticality.md](../../workflow/criticality.md)
- [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md)
