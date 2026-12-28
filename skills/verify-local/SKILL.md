---
name: verify-local
description: Run the consuming project's unified local validation entrypoint and collect real verification output. Use before opening or updating a pull request.
---

# Verify local

Run the same validation entrypoint locally that CI executes, and capture verifiable output before opening a pull request.

## Preconditions

- Identify the project's single validation command (for example `./scripts/validate.sh` or the command documented in the project's `AGENTS.md` or `CONTRIBUTING.md`), per [workflow/integration.md](../../workflow/integration.md#one-script-same-in-ci-and-local).

## Procedure

1. Run the project's local validation entrypoint covering build, tests, coverage, linters, formatters, type-checks, and security checks.
2. If any check fails, fix the underlying cause in code or tests and rerun the full validation entrypoint until clean.
3. Classify the change's evidence tier (`T0` through `T4`) using [skills/blocks/evidence-tiers.md](../blocks/evidence-tiers.md).
4. Record the exact commands run and their real output, separating the execution timeline from your analysis.

## Stop points

- Never weaken a gate, lower a coverage threshold, or suppress a lint rule to make validation pass, per [workflow/review.md](../../workflow/review.md#no-weakening-gates-to-make-ci-green).
- Never fabricate, edit, or summarize away failing output.

## Deliverables

- Clean local validation pass and real execution evidence ready for the pull request description.

## Authoritative references

- [workflow/integration.md](../../workflow/integration.md#one-script-same-in-ci-and-local)
- [workflow/delivery.md](../../workflow/delivery.md#the-pipeline)
- [workflow/review.md](../../workflow/review.md#no-weakening-gates-to-make-ci-green)
- [skills/blocks/evidence-tiers.md](../blocks/evidence-tiers.md)
