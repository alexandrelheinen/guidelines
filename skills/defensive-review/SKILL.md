---
name: defensive-review
description: Audit numerical code, control loops, planners, and C1/C2 modules against defensive programming invariants. Use before merging changes to safety-relevant, bounded-resource, or numerical code.
---

# Defensive review

Audit high-consequence code against contracts, bounded resources, error handling, parameter rules, and numerical invariants.

## Preconditions

- Determine the module's criticality level (`C0`, `C1`, or `C2`) using [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md).

## Procedure

Walk through every section of [style/defensive.md](../../style/defensive.md) against the diff:

1. **Contracts and assertions**: verify boundary validation, preconditions, postconditions, and internal assertions.
2. **Failure response**: check that failures propagate typed errors or enter a safe state rather than falling back to silent defaults, per [style/errors.md](../../style/errors.md).
3. **Illegal states and bounded resources**: verify types prevent illegal states and loops, queues, and allocations have explicit upper bounds.
4. **Numerical rules**: check floating-point comparisons, ordering, NaN/domain propagation, angle wrapping, and control output clamping.
5. **Sampling and time**: check monotonic clocks, fixed step assumptions, and time-unit consistency.
6. **Parameters**: verify physical or tunable constants follow [style/parameters.md](../../style/parameters.md) and document units and ranges.
7. Flag items that only a human can verify, per [style/defensive.md](../../style/defensive.md#what-only-a-human-can-check).

## Human gate

Escalate any unresolved invariant violation, undocumented deviation, or human-only check before merge.

## Deliverables

- Section-by-section defensive audit with file/line evidence and explicit human-check items.

## Authoritative references

- [style/defensive.md](../../style/defensive.md)
- [workflow/criticality.md](../../workflow/criticality.md)
- [style/errors.md](../../style/errors.md)
- [style/parameters.md](../../style/parameters.md)
- [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md)
