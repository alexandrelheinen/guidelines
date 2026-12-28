---
name: tdd-cycle
description: Execute red-green-refactor implementation driven by specification acceptance criteria and module criticality. Use when implementing approved features, modules, or bug fixes.
---

# TDD cycle

Implement behavior in small test-first increments tied directly to acceptance criteria and module criticality.

## Preconditions

- Approved specification and plan (or a reproduced bug contract for a small fix).
- Criticality level identified for all touched modules using [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md).

## Procedure

1. Select the next untested acceptance criterion or edge case from the spec or bug contract.
2. **Red**: write a failing test first that asserts the required behavior and references its traceability id, following [workflow/tdd.md](../../workflow/tdd.md). Run the test and confirm it fails for the expected reason.
3. **Green**: write the smallest code change that makes the test pass without breaking existing tests.
4. **Refactor**: clean up duplication, naming, comments, and error handling while keeping every test green.
5. Apply the cumulative testing and code requirements for the module's criticality level (`C0`, `C1`, or `C2`) in [workflow/criticality.md](../../workflow/criticality.md#what-each-level-requires).
6. Repeat steps 1 through 5 until every in-scope acceptance criterion is covered and traceable in the spec table.

## Stop points

- Stop and escalate to the human if an acceptance criterion is ambiguous, contradictory, or requires a deliberate deviation from [workflow/criticality.md](../../workflow/criticality.md#deviations).
- Never weaken a test, skip a failing check, or lower a coverage gate to turn the suite green.

## Deliverables

- Traceable tests and scoped implementation commits ready for local verification.

## Authoritative references

- [workflow/tdd.md](../../workflow/tdd.md)
- [workflow/criticality.md](../../workflow/criticality.md)
- [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md)
