---
name: release-delivery
description: Prepare and verify a versioned release from merged main through pipeline checks and deployment verification. Use when cutting a release tag, changelog entry, or deployment rollout.
---

# Release delivery

Take a merged change on `main` through versioning, automated delivery verification, and rollout confirmation.

## Preconditions

- All target pull requests are merged by a human onto `main` with green CI.
- Confirm whether the release moves a physical machine, which triggers the stricter delivery rules in [workflow/delivery.md](../../workflow/delivery.md#software-that-moves-a-physical-machine).

## Procedure

1. Verify `main` is clean and green in CI, following [workflow/delivery.md](../../workflow/delivery.md#the-pipeline).
2. Update release metadata and `CHANGELOG.md` according to the repository's versioning policy (see [CONTRIBUTING.md](../../CONTRIBUTING.md#versioning) for this library, or the consuming project's release policy).
3. Follow the delivery sequence in [workflow/delivery.md](../../workflow/delivery.md#the-sequence), using only scoped pipeline credentials per [workflow/delivery.md](../../workflow/delivery.md#credentials).
4. Verify the built artifact or deployed system produces expected live behavior and record real evidence.

## Human gate

Stop for explicit human approval before creating public tags, publishing packages, or deploying to production or hardware environments.

## Deliverables

- Verified release candidate or live deployment confirmation with recorded evidence.

## Authoritative references

- [workflow/delivery.md](../../workflow/delivery.md)
- [workflow/review.md](../../workflow/review.md)
- [CONTRIBUTING.md](../../CONTRIBUTING.md#versioning)
