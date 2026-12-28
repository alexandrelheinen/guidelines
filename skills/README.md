# Consumer skills

Modular, agent-installable skills that execute the workflows defined in this
library without duplicating its standards. Every `SKILL.md` holds only the
procedure (triggers, preconditions, numbered steps, human gates, and
deliverables) and links back to the authoritative prose in the repository root.

## Four-layer architecture

| Layer | Responsibility | Where it lives |
|---|---|---|
| 1. Always-active invariants | Rules that apply on every turn without waiting for a skill invocation: prose rules, naming, SDD/TDD gates, human-only merge, and no fabricated evidence | Consuming project's `AGENTS.md` / `CLAUDE.md` importing `@.guidelines/...` plus CI hooks |
| 2. Atomic skills | Short, single-phase procedures reusable across workflows | `skills/<name>/SKILL.md` |
| 3. Composite pipelines | Step tables chaining atomic skills with explicit human gates, plus the general entry skill that routes a task to one of them | `skills/*-pipeline/SKILL.md` and `skills/sdd-tdd-workflow/SKILL.md` |
| 4. Reference blocks and deterministic scripts | Lightweight pointer blocks and local shell checks that save tokens | `skills/blocks/` and `skills/scripts/` |

Skills in this folder are strictly **consumer skills**. They point to
[workflow/](../workflow/integration.md), [style/](../style/naming.md),
[agents/](../agents/writing.md), [domains/](../domains/robotics.md), and
[templates/](../templates/pr.md); they never restate or override those rules,
and they never waive a human review gate. See
[agents/skills.md](../agents/skills.md) and
[integrations/toolkits.md](../integrations/toolkits.md).

## Catalog

The catalog holds 18 skills: 11 atomic skills, 1 optional domain skill, 5 composite pipelines, and 1 general entry skill.

### General entry skill

| Skill | Use when | Routes to |
|---|---|---|
| [sdd-tdd-workflow](sdd-tdd-workflow/SKILL.md) | Starting any development activity before the pipeline is chosen | One of the five composite pipelines |

### Composite pipelines

| Skill | Use when | Human gates |
|---|---|---|
| [v-cycle-pipeline](v-cycle-pipeline/SKILL.md) | Starting a new feature, architecture change, usage change, or new module | Spec, plan, code review and merge |
| [bug-pipeline](bug-pipeline/SKILL.md) | Fixing a defect with a failing regression test first | Code review and merge |
| [spec-pipeline](spec-pipeline/SKILL.md) | Landing a standalone specification or RFC before implementation | Spec approval and merge |
| [investigation-pipeline](investigation-pipeline/SKILL.md) | Investigating options and recording a decision in `docs/decisions.md` | Plan approval, code review and merge |
| [chore-pipeline](chore-pipeline/SKILL.md) | Running scoped maintenance, tooling, dependency, or documentation work | Code review and merge |

### Atomic skills

| Skill | Role | Primary standards |
|---|---|---|
| [sdd-spec](sdd-spec/SKILL.md) | Draft a specification with traceability ids | [workflow/sdd.md](../workflow/sdd.md), [templates/spec.md](../templates/spec.md) |
| [plan-gate](plan-gate/SKILL.md) | Draft interfaces, seams, and the test plan on the issue, then stop for Gate 2 | [workflow/integration.md](../workflow/integration.md), [workflow/tdd.md](../workflow/tdd.md) |
| [tdd-cycle](tdd-cycle/SKILL.md) | Implement test-first increments scaled to criticality | [workflow/tdd.md](../workflow/tdd.md), [workflow/criticality.md](../workflow/criticality.md) |
| [branch-sync](branch-sync/SKILL.md) | Sync with `origin/main` and create or rebase a branch | [workflow/branching.md](../workflow/branching.md), [workflow/commits.md](../workflow/commits.md) |
| [verify-local](verify-local/SKILL.md) | Run the project's single validation entrypoint and collect evidence | [workflow/integration.md](../workflow/integration.md), [workflow/delivery.md](../workflow/delivery.md) |
| [open-pr](open-pr/SKILL.md) | Create atomic Conventional Commits and open a PR | [workflow/commits.md](../workflow/commits.md), [templates/pr.md](../templates/pr.md) |
| [review-diff](review-diff/SKILL.md) | Audit a diff on standards and spec axes separately | [workflow/review.md](../workflow/review.md), [agents/claude.md](../agents/claude.md) |
| [defensive-review](defensive-review/SKILL.md) | Audit numerical, control-path, and `C1`/`C2` code | [style/defensive.md](../style/defensive.md), [workflow/criticality.md](../workflow/criticality.md) |
| [prose-review](prose-review/SKILL.md) | Run deterministic typography lint and editorial self-review | [agents/writing.md](../agents/writing.md) |
| [article-draft](article-draft/SKILL.md) | Plan, draft, and review long-form published articles | [agents/article.md](../agents/article.md), [agents/writing.md](../agents/writing.md) |
| [release-delivery](release-delivery/SKILL.md) | Prepare and verify a versioned release or rollout | [workflow/delivery.md](../workflow/delivery.md) |

### Optional domain skills

| Skill | Role | Primary standards |
|---|---|---|
| [robotics-review](robotics-review/SKILL.md) | Audit software that moves a physical machine | [domains/robotics.md](../domains/robotics.md), [style/defensive.md](../style/defensive.md) |

### Reference blocks and deterministic scripts

| Path | Purpose |
|---|---|
| [blocks/prose-self-review.md](blocks/prose-self-review.md) | Pointer block for mechanical and editorial prose checks |
| [blocks/evidence-tiers.md](blocks/evidence-tiers.md) | Pointer block for `T0` through `T4` evidence selection |
| [blocks/criticality-matrix.md](blocks/criticality-matrix.md) | Pointer block for `C0`, `C1`, and `C2` requirements |
| [scripts/prose-lint.sh](scripts/prose-lint.sh) | Local typography and contraction check matching CI |
| [scripts/check-links.sh](scripts/check-links.sh) | Verifies every relative Markdown link under `skills/` |

Each skill also ships `agents/openai.yaml` metadata so Codex, Cursor, and
Claude Code discover display names, short descriptions, and default prompts
out of the box.

## Installation

### Option 1 - Submodule mount (recommended)

Mount this repository at `.guidelines` so every relative link inside
`skills/` resolves against the pinned standards:

```bash
git submodule add -b main https://github.com/alexandrelheinen/guidelines.git .guidelines
```

Include the thin skill index from your project's `AGENTS.md` or `CLAUDE.md`:

```markdown
@.guidelines/skills/AGENTS.md
```

To expose individual skills to agents that auto-discover `.agents/skills/`
or `.claude/skills/`, symlink the skills you want into the project:

```bash
mkdir -p .agents/skills
for d in .guidelines/skills/*/; do
  name=$(basename "$d")
  case "$name" in blocks|scripts) continue ;; esac
  ln -sfn "../../.guidelines/skills/$name" ".agents/skills/$name"
done
```

Replace `.agents/skills` with `.claude/skills` when targeting Claude Code
specifically.

### Option 2 - Agent skill installer

Tools that follow the standard `skills/<name>/SKILL.md` layout can install
directly from this repository:

```bash
npx skills add alexandrelheinen/guidelines
```

When installing skills without the `.guidelines` submodule, mount or pin this
repository alongside them so agents can follow the relative links to the
authoritative standards files.

## Project overrides and extending the catalog

- **Local overrides**: a consuming project may deviate from a guideline on
  purpose by documenting the rule and reason in its own `CONTRIBUTING.md` or
  `docs/guidelines.md`, as described in
  [CONTRIBUTING.md](../CONTRIBUTING.md#documenting-a-local-override).
- **Adding a new skill**: keep every `SKILL.md` procedural, link to existing
  standards rather than copying them, add `agents/openai.yaml`, register the
  skill in [skills/AGENTS.md](AGENTS.md) and this README, and run both
  `bash skills/scripts/prose-lint.sh` and `bash skills/scripts/check-links.sh`
  before opening a pull request.
