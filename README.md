# Guidelines

Centralized development guidelines shared across my personal projects, consumed
as a git submodule. Licensed under [CC BY 4.0](LICENSE); see
[CONTRIBUTING.md](CONTRIBUTING.md) for how this repository changes and how
to pin a project to a specific version, and [CHANGELOG.md](CHANGELOG.md)
for what changed in each release.

## What lives here

- **Agent instructions**: writing and behavior guidelines for AI coding agents
  (Claude, etc.), meant to be referenced from each project's `AGENTS.md`.
- **Development cycle guidelines**: Spec-Driven Development (SDD) and
  Test-Driven Development (TDD) workflow standards, plus delivery from a
  merged change to a running system.
- **Language coding guidelines**: style and convention guides for Python,
  C++, C, Dart and Flutter, Node.js, SQL, Groovy, Terraform, Rust, Ruby,
  Kotlin, LaTeX, HTML and CSS, Docker, Wrangler, and others as needed.
- **Issue and PR templates**: aligned with the SDD + TDD workflow.
- **Toolkit arbitration**: which third-party agent packages the family
  installs, and which of these guidelines each one overrides.
- **Consumer skills**: modular, agent-installable procedural skills under
  [skills/](skills/README.md) plus an includable submodule index at
  [skills/AGENTS.md](skills/AGENTS.md).

## Usage

Add this repo as a submodule tracking `main`:

```bash
git submodule add -b main https://github.com/alexandrelheinen/guidelines.git guidelines
```

Then reference the relevant files from your project's `AGENTS.md` /
`CLAUDE.md` instead of duplicating guidance locally.

Pull in the latest guideline changes later with:

```bash
git submodule update --remote --merge
```

A project that wants stability over freshness can pin the submodule to a
tagged release instead of tracking `main`. See
[CONTRIBUTING.md](CONTRIBUTING.md#consuming-a-specific-version) for how.

## Structure

Two bridge files sit at the repository root, one per agent-tool family:
`AGENTS.md` for Cursor, Copilot, and other generic tools, and `CLAUDE.md`
for Claude Code specifically. Both point into the folders below rather
than repeating their content.

The `agents/` folder holds guidance about how an agent should behave and
write. `writing.md` covers the prose rules that apply everywhere:
argument, vocabulary, typography, and cadence, including the short forms
used in emails, comments, and posts. `article.md` adds structure rules
specific to long-form published content, building on `writing.md` rather
than repeating it. `claude.md` documents how a project should structure
its own agent-instruction files, plus the no-fabricated-evidence rule and
evidence-reporting tiers. `skills.md` covers the three layers of agent
guidance (standards, stack skills, workflow commands) and in-repo pins
for official library skills. `context.md` explains what belongs in this
shared library versus a single project's own files.

The `style/` folder holds cross-language conventions that belong to no
single language: `naming.md` for naming rules, `comments.md` for when and
how to document code, `errors.md` for error-handling strategy, and
`defensive.md` for code whose failure costs more than a rerun.

The `workflow/` folder holds the development-cycle guidelines. `sdd.md`
and `tdd.md` define Spec-Driven Development and Test-Driven Development on
their own; `integration.md` explains how the two combine into a single
V-cycle. `criticality.md` scales that rigor to what a failure costs and
defines the deviation procedure for breaking a rule on purpose.
`branching.md`, `commits.md`, and `review.md` cover how work moves from a
branch to a merged pull request. `delivery.md` covers how a merged
change becomes a versioned artifact and reaches a running system,
including the pipeline and credentials.

The `languages/` folder holds one file per language, named after its file
extension rather than its full name (`py.md`, `cpp.md`, `rs.md`, and so
on), so a project can point directly at the file matching the code it is
editing. Dart and Flutter live in
[`languages/dart.md`](languages/dart.md), SQL in
[`languages/sql.md`](languages/sql.md), Groovy and Jenkins pipelines in
[`languages/groovy.md`](languages/groovy.md), and Terraform in
[`languages/terraform.md`](languages/terraform.md), named after the tool.
Kotlin lives in [`languages/kt.md`](languages/kt.md), LaTeX in
[`languages/tex.md`](languages/tex.md), HTML and CSS in
[`languages/html.md`](languages/html.md), Docker in
[`languages/docker.md`](languages/docker.md), and Wrangler in
[`languages/wrangler.md`](languages/wrangler.md). Ruby notes for Jekyll
sites are in [`languages/rb.md`](languages/rb.md#jekyll-sites).

The `domains/` folder holds practice specific to a problem domain rather
than to a language: `robotics.md` for software that moves a machine,
covering which safety standards apply, the element-out-of-context framing
for a reusable library, input validation, the invariants worth asserting
in a planner or a controller, and the boundary between what a library owns
and what the integrating system owns. `simulation.md` covers MuJoCo and
Gazebo model assets, the boundary between simulator and algorithm code,
and simulation checks in CI.

The `templates/` folder holds the issue and pull-request templates that
follow the SDD and TDD workflow above: bug and feature issue templates
under `templates/issue/`, a pull-request template, and a standalone spec
template for starting new work.

The `integrations/` folder holds `toolkits.md`, the record of which
third-party agent packages the family installs, how each is pinned, and
which of this library's rules a package overrides. A project installing a
skillset or a plugin points there instead of settling the same conflict
privately.

The `skills/` folder holds the official consumer-skills layer: atomic
and composite workflow skills (with `agents/openai.yaml` metadata),
lightweight reference pointer blocks under `skills/blocks/`, deterministic
local scripts under `skills/scripts/`, a dedicated guide in
[skills/README.md](skills/README.md), and an includable submodule bridge in
[skills/AGENTS.md](skills/AGENTS.md).

File names across the repository are one word, or a language extension, by
convention. See `style/naming.md` for how that convention itself is
defined.
