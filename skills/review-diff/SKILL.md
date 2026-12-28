---
name: review-diff
description: Review a diff along two independent axes - standards compliance and specification fidelity - with evidence-backed findings. Use when reviewing a pull request or local diff before merge.
---

# Review diff

Evaluate a change on two separate axes so tidy code cannot hide a missing requirement.

## Preconditions

- Identify the originating spec or issue, the languages touched (to consult the matching `languages/<ext>.md`), and the highest criticality level via [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md).
- Run this review from a fresh context when possible, separate from the context that wrote the diff, per [workflow/review.md](../../workflow/review.md#running-a-review).

## Procedure

1. **Standards pass**: inspect the diff against the relevant `languages/<ext>.md` file(s), [style/naming.md](../../style/naming.md), [style/comments.md](../../style/comments.md), [style/errors.md](../../style/errors.md), [style/parameters.md](../../style/parameters.md), and the project's documented local overrides.
2. **Defensive pass (when applicable)**: if the diff touches numerical code, control paths, or `C1`/`C2` modules, run [defensive-review](../defensive-review/SKILL.md).
3. **Spec pass**: check every acceptance criterion and edge case in the originating spec against the diff and tests, noting any unimplemented or weakly tested requirement.
4. **Evidence check**: verify that the PR attaches real output matching its tier in [skills/blocks/evidence-tiers.md](../blocks/evidence-tiers.md) and weakens no CI gate.
5. Format every finding as one claim, the reason it matters in this diff, and the concrete evidence, per [workflow/review.md](../../workflow/review.md#running-a-review).

## Human gate

Report findings to the human reviewer. Automated review is layer 2 automation and never replaces human approval or merge, per [workflow/review.md](../../workflow/review.md#human-only-merge).

## Deliverables

- Structured review report separated into standards findings, spec findings, and evidence verification.

## Authoritative references

- [workflow/review.md](../../workflow/review.md)
- [agents/claude.md](../../agents/claude.md)
- [style/naming.md](../../style/naming.md)
- [style/comments.md](../../style/comments.md)
- [style/errors.md](../../style/errors.md)
- [style/parameters.md](../../style/parameters.md)
- [style/defensive.md](../../style/defensive.md)
- [workflow/criticality.md](../../workflow/criticality.md)
- [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md)
- [skills/blocks/evidence-tiers.md](../blocks/evidence-tiers.md)
