# Evidence tiers block

Shared pointer block for pull requests, reviews, and status updates. The
authoritative definitions live in
[agents/claude.md](../../agents/claude.md#reporting-evidence-scaled-to-blast-radius)
and [workflow/review.md](../../workflow/review.md#evidence-not-claims).

## Selection procedure

1. Classify the change's blast radius from `T0` to `T4` using the table in
   [Reporting evidence, scaled to blast radius](../../agents/claude.md#reporting-evidence-scaled-to-blast-radius).
2. Collect real execution output matching that tier. Follow
   [No fabricated evidence](../../agents/claude.md#no-fabricated-evidence).
3. Separate the timeline (commands actually run, in order) from the analysis
   (conclusions drawn from the output).
