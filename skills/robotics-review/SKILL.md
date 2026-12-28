---
name: robotics-review
description: Optional domain review for software that moves a physical machine, checking safety framing, stop categories, frames, units, and planner or controller invariants. Use when touching robotics or motion-control code.
---

# Robotics review

Audit motion, planning, perception-to-control, and hardware-boundary changes against robotics safety and engineering standards.

## Preconditions

- Assign the module's criticality level (`C1` or `C2`) using [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md).

## Procedure

Audit the diff against [domains/robotics.md](../../domains/robotics.md):

1. **Standards and scope**: confirm applicable standards and the element-out-of-context boundary between library and integrating system ([domains/robotics.md](../../domains/robotics.md#the-boundary)).
2. **Functional insufficiency and stopping**: check nominal-failure modes, stop categories, and supervision watchdogs.
3. **Input validation, frames, units, and time**: verify explicit coordinate frames, SI units, monotonic timestamps, and boundary validation.
4. **Invariants**: check planner, controller, map, and kinematics invariants in [domains/robotics.md](../../domains/robotics.md#invariants).
5. **Defensive checks**: run [defensive-review](../defensive-review/SKILL.md) on all numerical and control-path changes.
6. **Verification and field delivery**: confirm simulation/hardware verification tiers and field-delivery gates.

## Human gate

Hardware-facing and `C2` changes require explicit human safety sign-off before merge or field deployment.

## Deliverables

- Robotics domain review report noting verified invariants, open risks, and required human sign-offs.

## Authoritative references

- [domains/robotics.md](../../domains/robotics.md)
- [style/defensive.md](../../style/defensive.md)
- [workflow/criticality.md](../../workflow/criticality.md)
- [skills/blocks/criticality-matrix.md](../blocks/criticality-matrix.md)
