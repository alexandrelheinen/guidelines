# Prose self-review block

Shared pointer block for skills that draft or review prose. This block indexes
the checks; the authoritative rules live in [agents/writing.md](../../agents/writing.md).

## Mechanical pass

Run the deterministic script first:

```bash
bash skills/scripts/prose-lint.sh <target>
```

## Editorial pass

Walk through every item in the
[writing self-review checklist](../../agents/writing.md#self-review-checklist)
against the full draft:

1. Claim and audience: [Argument](../../agents/writing.md#argument).
2. Vocabulary: [Banned vocabulary](../../agents/writing.md#banned-vocabulary).
3. Typography: [Typography](../../agents/writing.md#typography).
4. Structure and cadence:
   [Cadence and connected prose](../../agents/writing.md#cadence-and-connected-prose-not-staccato)
   and [Banned structural patterns](../../agents/writing.md#banned-structural-patterns).
5. Timelessness for READMEs and `docs/`:
   [Documentation is timeless](../../agents/writing.md#documentation-is-timeless).
