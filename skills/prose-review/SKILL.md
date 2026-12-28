---
name: prose-review
description: Run deterministic typography lint and editorial self-review on Markdown, docs, PR descriptions, and comments. Use before committing prose or opening a pull request.
---

# Prose review

Verify that prose meets mechanical typography rules and editorial standards before publishing or committing.

## Procedure

1. Run the deterministic prose linter on the target file or directory:
   ```bash
   bash skills/scripts/prose-lint.sh <target>
   ```
2. Fix every mechanical violation reported by the script and rerun until it exits 0.
3. Complete the editorial pass indexed in [skills/blocks/prose-self-review.md](../blocks/prose-self-review.md) using the full checklist in [agents/writing.md](../../agents/writing.md#self-review-checklist).
4. For READMEs and files under `docs/`, remove dated status notes, history, and temporal words ("recently", "currently"), per [agents/writing.md](../../agents/writing.md#documentation-is-timeless).

## Deliverables

- Clean `prose-lint.sh` output and prose revised against the writing checklist.

## Authoritative references

- [agents/writing.md](../../agents/writing.md)
- [skills/blocks/prose-self-review.md](../blocks/prose-self-review.md)
- [skills/scripts/prose-lint.sh](../scripts/prose-lint.sh)
