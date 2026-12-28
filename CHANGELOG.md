# Changelog

All notable changes to this repository are documented here. The format
follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/);
versioning follows the scheme in
[CONTRIBUTING.md](CONTRIBUTING.md#versioning).

## [Unreleased]

### Changed

- `agents/writing.md` and `style/naming.md`: the writing rules apply
  explicitly to code documentation comments; the plain keyboard hyphen is
  the only separator, with no em dashes, vertical bars, or middle dots;
  phrasing is positive and direct; titles and headings name their subject
  and use "what", "when", "how", and "who" sparingly. The writing lint
  now fails on any em dash, middle dot, or spaced vertical-bar separator
  in Markdown.

### Added

- `skills/plan-gate/`, `skills/investigation-pipeline/`, and
  `skills/sdd-tdd-workflow/`: the plan gate for V-cycle step 2, the
  investigation pipeline that records a decision in `docs/decisions.md`,
  and the general entry skill that routes a development activity to one
  of the five composite pipelines. `skills/v-cycle-pipeline/SKILL.md`
  now calls `plan-gate` at step 2. `skills/AGENTS.md` and
  `skills/README.md` index the 18 skills.
- `languages/kt.md`, `languages/tex.md`, `languages/html.md`,
  `languages/docker.md`, and `languages/wrangler.md`: guidelines for
  Kotlin, LaTeX, HTML and CSS, Docker, and Wrangler configuration.
  `languages/rb.md` adds a short section on Jekyll sites.
- `domains/simulation.md`: model assets, the simulator boundary, and
  verification for MuJoCo and Gazebo. The README indexes the new guides.
- `skills/`: modular, agent-installable consumer skills layer comprising
  11 atomic skills (`sdd-spec`, `tdd-cycle`, `branch-sync`, `verify-local`,
  `open-pr`, `review-diff`, `defensive-review`, `prose-review`,
  `article-draft`, `release-delivery`, `robotics-review`), 4 composite
  pipelines (`v-cycle-pipeline`, `bug-pipeline`, `spec-pipeline`,
  `chore-pipeline`) with `agents/openai.yaml` Codex metadata, shared
  reference pointer blocks under `skills/blocks/`, deterministic scripts
  (`skills/scripts/prose-lint.sh`, `skills/scripts/check-links.sh`), a
  dedicated [skills/README.md](skills/README.md), and an includable
  submodule bridge at [skills/AGENTS.md](skills/AGENTS.md). Updated
  `agents/skills.md` and `README.md` to document this layer.
- `languages/sh.md`, `languages/py.md`, `languages/js.md`, and
  `languages/ts.md`: minimum linting and formatting tooling, namely
  `shellcheck` for shell, `black`, `ruff`, and `mypy --strict` for
  Python, and ESLint plus Prettier for JavaScript and TypeScript, with
  `tsc --noEmit` for TypeScript.
- `languages/sql.md`, `languages/groovy.md`, and
  `languages/terraform.md`: guidelines for SQL formatting, naming,
  migrations, and parameterized queries; declarative Jenkins pipelines,
  shared scripts, and credentials; and Terraform formatting, version
  pinning, state, and secrets.
- `languages/js.md`: a section on Node.js services and edge workers, and
  JSDoc documentation comments with types for plain JavaScript.
  `languages/ts.md` adds a JSDoc section. The README links the new files.
- `style/comments.md`: a cross-language rule requiring the unit, or the
  scale and valid range, on every documented parameter, return value,
  field, and constant, and a section on trailing `///<` and
  `/**< */` member comments. `languages/cpp.md` points at both.
- `languages/dart.md`: Dart and Flutter coding guideline, covering the
  pinned SDK, `dart format`, `flutter analyze` with documentation lints
  (`public_member_api_docs`, `comment_references`), Dart naming idioms,
  `///` dartdoc comments, and units, scales, and ranges in those
  comments. The README links it.
- `agents/skills.md`: three layers of agent guidance (standards in this
  library and project docs, stack skills that consume those standards,
  project workflow commands), preference for version-synced official
  library skills with in-repo pins, and a ban on converting this library
  into asserting skills. `agents/claude.md`, `agents/context.md`,
  `AGENTS.md`, `CLAUDE.md`, and the README point at it. Projects may keep
  an optional normative `docs/development-workflow.md`.
- `integrations/toolkits.md`: an SDD selection matrix (hand `docs/`,
  OpenSpec, cc-sdd, Spec Kit) with fit criteria, plus a row for official
  library skills.
- `workflow/delivery.md`: continuous integration, continuous delivery, and
  continuous deployment, chosen by the cost of a bad release. Software
  that moves a physical machine keeps a human approval before field
  deployment, and an automatic deployment only when the tests justify it.
  The sequence is CI on every change, then a versioned artifact, then
  approval, and that artifact is the shared reference between developers
  and deployers. The loop is plan, code, build, test, release, deploy,
  operate, monitor, with monitoring feeding the next plan. The pipeline
  is a versioned file, changed only through pull requests, with no
  pipeline configuration in the CI server UI. CI runs on the merge result
  with the target branch and is a required check. Security checks
  (leaked secrets, weak dependencies, insecure code) run in that same
  pipeline from the first push, and unauthorized access to the repository
  or to CI is a failed delivery. A credential is one named, revocable
  token per machine, stored in the operating system keychain or a vault.
- `domains/robotics.md`, and the `domains/` folder it opens, for practice
  tied to a problem domain rather than to a language. It covers which
  safety standards actually apply to a mobile robot as against a
  manipulator, the ISO 21448 separation of functional insufficiency from
  malfunction, stop categories and what software may and may not do in
  each, the windowed input-validity state machine from the AUTOSAR E2E
  specification, frame and timing conventions, interface shape, the
  invariants worth asserting in planners, controllers, maps and
  kinematics, verification practice led by metamorphic testing, and the
  boundary between what a library owns and what only the integrating
  system can own.

### Added

- `style/defensive.md`: cross-language rules for code whose failure costs
  more than a rerun. Where a contract check belongs, and the resolution of
  the conflict between Meyer's non-redundancy rule and validating at a
  public boundary; assertion practice with its published evidence stated
  at the strength the evidence actually supports; failure response chosen
  by context rather than by language; parse-do-not-validate and typestate;
  the bounded-resource rules; and the numerical rules for comparison,
  ordering, propagation, degenerate geometry, angles, and control output.
  Closes with the rules that no linter can check.
- `workflow/criticality.md`: three criticality levels assigned per module,
  a requirement matrix across them, the mandatory/required/advisory
  categories and the deviation procedure adapted from MISRA
  Compliance:2020, verification tiers by run cost, the toolchain
  constraints worth taking from tool qualification, and an explicit list
  of what this family does not adopt and why.

- `languages/rs.md`: a project layout section, covering the split of a
  workspace into crates along the dependency layering it wants enforced
  and keeping a library crate free of a binary's dependencies; acronym
  and trait naming, and the file naming a port may deviate from; the
  rustdoc spelling of the Google-style docstring sections as a mapping
  table with a worked example; test naming; and a section on crates
  compiled as an extension module for another language, covering the
  foreign signature as the contract, releasing the interpreter lock,
  injected callbacks as enums, borrowing the caller's buffers, stable-ABI
  artifacts, and shipping type declarations.
- `languages/rs.md`: a per-crate error enum in a workspace, every one of
  them converting into a single root error, so a caller matches on one
  type without the leaf crates depending on each other.
- `languages/rs.md`: bounded resources, covering the separation of
  `no_std` from allocation, the cross-compile gate that is the only honest
  proof of either, what fixed-capacity containers do not fix, and why no
  lint enforces the no-recursion rule.
- `languages/rs.md`: what each panic-freedom technique actually proves,
  and the three caveats that decide how `#[no_panic]` is wired into CI.
- `languages/rs.md`: the scheduled verification tools alongside the
  blocking ones, with the calibrations that contradict the obvious
  assumption: Miri cannot enter an FFI path, bounded model checking suits
  integer logic rather than floating point, no branch-coverage gate
  exists, and this class of tooling buys specification clarity more than
  bug discovery.
- `languages/rs.md`: a panic crossing into Python arrives as an exception
  derived from `BaseException`, which an ordinary handler passes over.
- `languages/py.md`: a critical-systems section covering the
  tool-versus-product-code decision, why `assert` is not a production
  check, the four incompatible tolerance defaults across the common
  comparison APIs, and bounded work at algorithm entry points.

### Changed

- `integrations/toolkits.md`: cc-sdd remains a `clave` pilot and is not
  the family default, especially not for brownfield or Cursor-first apps.
  Spec pipeline ownership follows the project's chosen layout (`docs/` by
  default; `.kiro/` only when cc-sdd is adopted). OpenSpec and Spec Kit
  stay options without a family-wide promotion. mattpocock-skills stays
  `clave`-only.
- `workflow/sdd.md`, `workflow/integration.md`, `workflow/tdd.md`, and
  `templates/spec.md`: hand-written `docs/` is the default spec home;
  `.kiro/` and cc-sdd phase mapping apply only when that toolkit is
  adopted.
- `languages/js.md`: React noted at a high level; Next-only guidance must
  not override a non-Next bundler choice.
- `languages/py.md`: web APIs point at the official FastAPI skill via
  library-skills rather than a parallel guide here.
- `style/naming.md`: a unit suffix kept on a config key or in a comment
  is a single short token (`_ms`, `_deg`, `_mm`). A spelled-out unit
  (`_degrees`, `_meters`) falls outside that exception.
- `domains/robotics.md`: a rigid transform is named destination first
  and source last, in `snake_case`
  (`point_in_base = base_from_cam @ point_in_cam`).
- `workflow/sdd.md` and `workflow/integration.md`: while a change is open,
  the issue is the working contract (spec and plan), a plan that exists
  only in a chat does not count, and at merge whatever has to last moves
  into `docs/<feature>.md`, indexed from the README. Three human review
  gates (spec, plan, code review) name the error each one catches. The
  full cycle applies to architecture, usage changes, new features, and
  new modules. A small, obvious fix skips it unless the cause is
  uncertain, in which case a short contract in the issue is enough, and
  refining the spec stops when further refinement would cost more than
  fixing the misunderstanding in code. Rigor levels are redefined:
  spec-first (criteria before code generation, and the spec may age),
  spec-anchored (the practical default: permanent docs kept aligned with
  the code by tests in CI), and spec-as-source (a spec change drives the
  code change and needs strong validation).
- `workflow/branching.md`: what happens on a push to `main` follows the
  project's delivery policy.
- `workflow/review.md` and `workflow/commits.md`: point at the pipeline
  and the credential rule in `workflow/delivery.md`.
- `agents/claude.md`: `CONTRIBUTING.md` remains the process constitution.
  Project rules live in the README and `docs/`, for humans and agents.
  `CLAUDE.md` holds short, verifiable agent behavior, enforces nothing,
  and is distinct from automatic memory, which gets audited. Generate it
  once with `/init`, import `@AGENTS.md` when that file exists, and check
  what loaded with `/memory`. `agents/context.md` records the same split.
- `languages/cs.md`: a .NET Framework desktop project is built with
  MSBuild, tested with `dotnet test`, on a build machine that has the
  build tools installed.
- `templates/spec.md` and `templates/issue/feature.md`: an edge-cases
  section, and behavior stated before endpoint or format details.
- `agents/writing.md` now requires prose that asks a reader to believe or
  do something to be an argument: one claim a skeptical reader could
  reject, the grounds, and the warrant that connects them, with the point
  placed where a reader looks for emphasis. A list is allowed under a
  sentence that says what the items show. Emails, comments, and short
  posts use the same shape and show less ground. The claim stays with the
  human author. An agent who cannot find one asks, rather than inventing
  the point of view. The sources added for that rule are Toulmin, Minto,
  Gopen and Swan, Williams and Bizup, Booth, Graff and Birkenstein,
  Perelman and Olbrechts-Tyteca, and Aristotle's "Rhetoric".
  `agents/article.md` treats each section as a reason under the piece's
  claim. Commit bodies, review comments, code comments, and the pull
  request summary point at the same rule.
- `workflow/tdd.md`: the Rust entry for marking intentionally
  unimplemented work now pairs `todo!("<reason>")` with
  `#[should_panic(expected = "<reason>")]`, so the marker names what is
  blocking the work and has to change in the commit that lands the
  implementation. Test layout notes that Rust's unit/integration split is
  forced by visibility rather than chosen.
- `style/naming.md`: test names drop the `test_` prefix in a framework
  whose attribute already marks the function.
- `style/comments.md`: the Rust entry names the rustdoc headings instead
  of deferring to the C++ and Python shapes.

## [1.3.0] - 2026-09-23

### Added

- `style/parameters.md`: the four-part split of an algorithm (inputs,
  outputs, parameters, logic), the rule that design parameters live in
  configuration rather than in source, what may stay as a code literal
  (unit conversions, algebraic identities, language and architecture
  thresholds), and the ban on comments that quote shipped configuration
  values. `style/comments.md` links to it.

## [1.2.0] - 2026-09-10

### Added

- `integrations/toolkits.md`: the record of which third-party agent
  packages the family installs (cc-sdd, mattpocock-skills, caveman), how
  each is pinned, and which of these guidelines each one overrides. It
  sorts skills into those that consume the project's standard and those
  that assert a competing one, arbitrates every known conflict in a table,
  and sets the rule that a package is promoted beyond a pilot project only
  after real work has run through it. All three are currently pilots in
  `clave` alone; no other project is out of conformance for not having
  them.
- `agents/writing.md`: a "Documentation is timeless" section. A README or a
  document under `docs/` describes what the thing is, in the present tense,
  and does not narrate what happened to the project. Dated status notes,
  "recently", and accounts of what the code used to be belong to git, the
  changelog, and the issue tracker. A claim about something outside the
  project may still carry a date, since that is what tells a reader when to
  recheck it. The self-review checklist gained a matching item.
- `agents/writing.md`: a "Compression tools" section scoping caveman and
  anything like it to throwaway output, never to committed prose, with a
  warning that a plugin registering a `SessionStart` hook is active from
  installation whatever its documentation implies.
- `agents/claude.md`: a "Pointer wording" section, that a missed rule is
  usually a badly worded pointer before it is a placement problem, and a
  "Declaring the project's toolkit" section on recording the pin the
  installer actually wrote rather than the tag that was meant.
- `agents/context.md`: a "Project history is not documentation" section and
  a table row separating a project's toolkit pins from the arbitration that
  belongs in this library.
- `workflow/tdd.md`: a "Seams" section, test at the public boundary and
  agree the boundaries before writing the tests, and a "Running the loop
  per task" section for when a toolkit drives red-green-refactor with the
  reviewer role separated from the implementer.
- `workflow/review.md`: a "Running a review" section splitting review into
  a standards axis and a spec axis, run separately so a tidy diff cannot
  talk a reviewer out of a missing requirement.
- `workflow/integration.md`: a mapping from the six V-cycle steps to the
  cc-sdd phases, and the note that verification and merge are the two steps
  a toolkit does not get to redefine.

### Changed

- `workflow/sdd.md`: specs live in `.kiro/specs/` for a project running
  cc-sdd and in `docs/` for every other project, with `docs/decisions.md`
  staying put in both layouts. The gating rule now states that a toolkit
  offering to skip the spec is making a suggestion rather than granting
  permission: a human may waive the spec, a skill may not waive it on the
  human's behalf.
- `agents/claude.md`: the conflict resolution order now names installed
  skills and plugins explicitly, below this library and above general
  language best practices.
- `templates/spec.md`: notes that it serves projects writing specs by hand
  under `docs/`, and becomes a content checklist for a project whose specs
  are generated by cc-sdd.
- `languages/cmake.md`: dropped "currently" from the formatter note, per
  the new timeless-documentation rule.
- `README.md`, `AGENTS.md`, `CLAUDE.md`: point at `integrations/toolkits.md`.

## [1.1.0] - 2026-09-10

### Changed

- `languages/rs.md`: replaced the placeholder file with a full Rust
  guideline. It sets edition 2024 and a pinned toolchain, a stable-only
  `rustfmt.toml` at 100 columns, lint tiers configured through the
  `[workspace.lints]` table (a baseline for every crate and a hardened
  restriction set for real-time, `unsafe`, and FFI crates), an unsafe-code
  policy built on `SAFETY` comments and Miri, panic and arithmetic rules,
  `thiserror` error enums over `Box<dyn Error>`, rustdoc conventions,
  dependency and supply-chain gates, FFI rules, and the required tool
  list with the commands a project's validate script runs. The rules
  derive from the Safety-Critical Rust Coding Guidelines and the Linux
  kernel Rust coding guidelines, both cited inline where a rule maps to
  one of theirs.
- `workflow/tdd.md`: added the Rust form of marking intentionally
  unimplemented work (`todo!()` plus a `#[should_panic]` test), alongside
  the existing Python and C++ entries.

## [1.0.0] - 2026-09-09

### Added

- `style/naming.md`, `style/comments.md`, `style/errors.md`: cross-language
  naming, documentation, and error-handling conventions.
- `workflow/sdd.md`, `workflow/tdd.md`, `workflow/integration.md`,
  `workflow/branching.md`, `workflow/commits.md`, `workflow/review.md`: the
  Spec-Driven Development and Test-Driven Development process, and how
  work moves from a branch to a merged pull request.
- `agents/writing.md`, `agents/article.md`: prose rules and long-form
  article structure, grounded in Orwell's writing rules, plain-English
  standards, and published research on AI-generated text.
- `agents/claude.md`, `agents/context.md`: how a project should structure
  its own agent-instruction files, the no-fabricated-evidence rule, and
  what belongs in this library versus a project's own files.
- `languages/py.md`, `languages/cpp.md`, `languages/c.md`,
  `languages/cmake.md`, `languages/sh.md`, `languages/rb.md`,
  `languages/rs.md`, `languages/js.md`, `languages/ts.md`,
  `languages/cs.md`: per-language coding guidelines.
- `templates/issue/bug.md`, `templates/issue/feature.md`, `templates/pr.md`,
  `templates/spec.md`: issue and pull-request templates aligned with the
  SDD and TDD workflow.
- Root `AGENTS.md` and `CLAUDE.md` bridge files, the latter using Claude
  Code's `@import` syntax for the highest-priority guidelines.
- `LICENSE` (CC BY 4.0), `CONTRIBUTING.md`, and this changelog.
- `.github/workflows/writing-lint.yml`: CI enforcement of the writing
  guideline on every push and pull request. Headings, titles, and table
  cells fail the build if they contain an em dash; the whole repository
  fails on an en dash, a curly quote, the ellipsis character, or an
  English contraction.
- `.gitattributes`: forces LF line endings for every text file,
  regardless of a contributor's local Git configuration.
- README: the submodule update command
  (`git submodule update --remote --merge`) and a pointer to pinning a
  specific version instead of tracking `main`.

### Changed

- `languages/cpp.md`: resolved the C++ style conflict between projects.
  The `.clang-format` shared by `bossa` and `fret` is now the settled
  house style; a project shipping different parameters should migrate to
  it, not keep it as a second accepted style.
- `agents/writing.md`: resolved the conflict with `website`'s established
  editorial voice. An occasional em dash is now allowed in body prose;
  headings, titles, and table cells still never take one, and en dashes,
  curly quotes, the ellipsis character, and English contractions remain
  banned everywhere.
