# Review and merge

## Three constraint layers

Three independent layers keep agent-assisted work safe, each catching what
the others miss:

| Layer | Mechanism | Purpose |
|---|---|---|
| 1, guidelines | Thin agent-instruction files pointing to this library, the project's README and `docs/`, and its `CONTRIBUTING.md` | Same rules for humans and agents; no separate, weaker standard for AI-authored work |
| 2, automation | The versioned pipeline in [delivery.md](delivery.md): build, tests, coverage, lint, and the security checks | Blocks a broken build, a regression, a leaked secret, a weak dependency, and insecure code. The check runs on the merge result with the target branch and is required to merge |
| 3, review | Manual merge, human judgment | Validates intent and architecture fit that automation cannot check |

## Running a review

Review a diff along two independent axes, because they fail differently:

- **Standards**: does the code follow what this project documents, meaning
  the language file in this library plus whatever the project adds on top?
- **Spec**: does the code do what the originating spec asked for, including
  the acceptance criteria it did not implement?

Running the two separately keeps a reviewer from talking itself out of a
missing requirement because the code it is reading is tidy. The
`code-review` skill in the mattpocock skillset does exactly this, in
parallel subagents, and it is the preferred mechanism where it is
installed: it reads the project's documented standards rather than
asserting its own, which is the kind of skill worth reaching for. See
[integrations/toolkits.md](../integrations/toolkits.md#the-governing-principle).

The mechanism is free to change. What does not change is that both axes get
covered and that the reviewer is not the same context that wrote the code.

Write the review comment as one claim, the reason it matters in this
diff, and the evidence. That is what
[writing.md](../agents/writing.md#emails-comments-and-short-posts) asks of
any comment.

## Human-only merge

Agents open and update pull requests; they do not merge them, ever,
regardless of how confident the automated checks look. A human approves
and merges. This is a hard rule, and it holds no matter how many review
subagents signed off first: an automated reviewer is a mechanism inside
layer 2, not a substitute for layer 3.

The one exception is a maintainer who asks for a merge directly in the
active task, which is the maintainer exercising layer 3 rather than an
agent bypassing it. That exception still requires green CI on the pull
request head (see [CI green before any merge](#ci-green-before-any-merge)).

An agent's job ends at "PR is open, CI is green, here is the evidence." It
does not end at "merged."

## CI green before any merge

No merge is authorized while required CI is red, pending, cancelled, or
missing on the pull request head. That holds for agents and for humans
acting through an agent.

An agent must not:

- Merge a pull request.
- Treat a pull request as mergeable, ready to merge, or approved for
  merge.
- Recommend or request merge.
- Run a merge command, press a merge control, or accept a merge tool
  suggestion.

until every required check on the current head commit has completed
successfully. Local green (`scripts/validate.sh` or equivalent) is not a
substitute for the CI result on that head. A green run on an older commit
is not a green run on the head.

If the forge cannot enforce required status checks (for example a plan
limit on private repositories), this rule still binds the agent: the
absence of forge-side enforcement does not authorize a merge.

When a maintainer asks to merge and CI is not green, the agent refuses,
reports the failing or unfinished checks, and does not merge.

## No weakening gates to make CI green

If a quality gate is failing, fix the underlying problem. Do not lower a
coverage threshold, comment out a failing test, add a blanket `# noqa`, or
otherwise weaken the gate to get a green checkmark. If a gate is genuinely
wrong for a specific case, that is a `docs/decisions.md` entry proposing the
change, reviewed like any other spec change, not a silent edit slipped into
the same PR that needed it to pass.

## PR requirements

- Description links the originating issue and spec.
- A checklist mapping to the spec's acceptance criteria, with items checked
  only once actually verified (not aspirationally, before running
  anything).
- For UI changes: visual evidence (screenshots or a recorded pass) attached
  to the PR, not just claimed in the description.
- CI green before requesting or authorizing merge. The green check is
  on the pull request head (and, when the forge provides it, the merge
  result with the target branch). Required checks are mandatory. See
  [CI green before any merge](#ci-green-before-any-merge) and
  [delivery.md](delivery.md#the-pipeline).

## Evidence, not claims

Do not report a task as done, a bug as fixed, or a test as passing without
attaching the evidence (a command's actual output, a screenshot, a test
report), not a description of what should have happened. Scale the amount
of evidence to the blast radius of the change: a one-line typo fix needs
none of this; a change touching a hot path, hardware interface, or public
API needs a full run's output attached.

This extends to demonstrations: a screenshot or recording must reflect
real, unedited output. Do not composite images, fake data when a live
source is empty, or otherwise make something "look correct" that is not
backed by real behavior. Treat "looks right in the screenshot" without the
underlying behavior actually being correct as a failed task, not a
workaround. See [agents/claude.md](../agents/claude.md) for the full
no-fabricated-evidence rule.

## Merge policy

- **Rebase and merge**, keeping history linear. Squash only when a
  feature branch's intermediate commits are genuinely not worth preserving
  (e.g. "wip", "fix typo" churn). Prefer atomic commits from the start so
  squashing is not necessary.
- No force-push to `main`.
