# Criticality matrix block

Shared pointer block for scaling testing, defensive checks, and review depth
to module risk. The authoritative table lives in
[workflow/criticality.md](../../workflow/criticality.md).

## Selection procedure

1. Identify the highest criticality level (`C0`, `C1`, or `C2`) across all
   touched modules and any module that depends on them, per
   [Levels](../../workflow/criticality.md#levels).
2. Apply the cumulative requirements for that level from
   [What each level requires](../../workflow/criticality.md#what-each-level-requires).
3. Record any deliberate exception before merging, following
   [Deviations](../../workflow/criticality.md#deviations).
