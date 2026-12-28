# Guidelines consumer skills index

Includable bridge for repositories that mount this library as a `.guidelines`
submodule. Import this file from the consuming project's `AGENTS.md` or
`CLAUDE.md` with `@.guidelines/skills/AGENTS.md`.

These skills are **procedural consumers** of the standards in this library.
They never replace always-active invariants (`agents/writing.md`,
`style/naming.md`, SDD/TDD gating rules, human-only merge in
`workflow/review.md`, and no fabricated evidence in `agents/claude.md`),
and project-local overrides in `CONTRIBUTING.md` or `docs/` remain binding.

## General entry point

- [sdd-tdd-workflow](sdd-tdd-workflow/SKILL.md) - classify any development activity and route it to the matching pipeline below (`.guidelines/skills/sdd-tdd-workflow/SKILL.md`). Start here when the pipeline is not already chosen.

## Composite pipelines (pick by work type)

| Work type | Skill | Path when mounted at `.guidelines/` |
|---|---|---|
| New feature, architecture change, usage change, or new module | [v-cycle-pipeline](v-cycle-pipeline/SKILL.md) | `.guidelines/skills/v-cycle-pipeline/SKILL.md` |
| Defect fix with reproduction and regression test | [bug-pipeline](bug-pipeline/SKILL.md) | `.guidelines/skills/bug-pipeline/SKILL.md` |
| Standalone specification or RFC for Gate 1 review | [spec-pipeline](spec-pipeline/SKILL.md) | `.guidelines/skills/spec-pipeline/SKILL.md` |
| Investigation whose deliverable is a decision record | [investigation-pipeline](investigation-pipeline/SKILL.md) | `.guidelines/skills/investigation-pipeline/SKILL.md` |
| Scoped maintenance, tooling, dependency, or docs chore | [chore-pipeline](chore-pipeline/SKILL.md) | `.guidelines/skills/chore-pipeline/SKILL.md` |

## Atomic skills (invoke directly when a single phase is needed)

- [sdd-spec](sdd-spec/SKILL.md) - draft a specification and acceptance criteria (`.guidelines/skills/sdd-spec/SKILL.md`).
- [plan-gate](plan-gate/SKILL.md) - draft interfaces and the test plan on the issue, then stop for Gate 2 (`.guidelines/skills/plan-gate/SKILL.md`).
- [tdd-cycle](tdd-cycle/SKILL.md) - run red-green-refactor scaled to criticality (`.guidelines/skills/tdd-cycle/SKILL.md`).
- [branch-sync](branch-sync/SKILL.md) - sync with `origin/main` and branch or rebase cleanly (`.guidelines/skills/branch-sync/SKILL.md`).
- [verify-local](verify-local/SKILL.md) - run the project's unified local validation script (`.guidelines/skills/verify-local/SKILL.md`).
- [open-pr](open-pr/SKILL.md) - create atomic Conventional Commits and open a PR with evidence (`.guidelines/skills/open-pr/SKILL.md`).
- [review-diff](review-diff/SKILL.md) - review a diff on standards and spec axes separately (`.guidelines/skills/review-diff/SKILL.md`).
- [defensive-review](defensive-review/SKILL.md) - audit numerical, control-path, and `C1`/`C2` modules (`.guidelines/skills/defensive-review/SKILL.md`).
- [prose-review](prose-review/SKILL.md) - run deterministic typography lint and editorial self-review (`.guidelines/skills/prose-review/SKILL.md`).
- [article-draft](article-draft/SKILL.md) - plan, draft, and review a long-form article (`.guidelines/skills/article-draft/SKILL.md`).
- [release-delivery](release-delivery/SKILL.md) - prepare and verify a versioned release or rollout (`.guidelines/skills/release-delivery/SKILL.md`).

## Optional domain skills

- [robotics-review](robotics-review/SKILL.md) - audit software that moves a physical machine (`.guidelines/skills/robotics-review/SKILL.md`).

## Deterministic scripts and blocks

- Prose lint: `bash .guidelines/skills/scripts/prose-lint.sh [target]` ([prose-lint.sh](scripts/prose-lint.sh)).
- Link check (for this library): `bash .guidelines/skills/scripts/check-links.sh` ([check-links.sh](scripts/check-links.sh)).
- Shared pointer blocks: [prose-self-review.md](blocks/prose-self-review.md), [evidence-tiers.md](blocks/evidence-tiers.md), [criticality-matrix.md](blocks/criticality-matrix.md).

For installation options, architecture, and extension rules, see
[skills/README.md](README.md).
