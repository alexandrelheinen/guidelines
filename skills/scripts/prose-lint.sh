#!/usr/bin/env bash
set -euo pipefail

# Local deterministic prose lint matching .github/workflows/writing-lint.yml.
# Usage: bash skills/scripts/prose-lint.sh [target_dir]

target="${1:-.}"
status=0

# 1. Headings must not contain an em dash.
hits=$(grep -RPn '^#{1,6}' --include='*.md' --exclude-dir=.git "$target" | grep -F '—' || true)
if [ -n "$hits" ]; then
  echo "$hits" >&2
  echo "ERROR: Em dash found in a heading (see agents/writing.md#typography)." >&2
  status=1
fi

# 2. Table rows must not contain an em dash.
hits=$(grep -RPn '^\s*\|' --include='*.md' --exclude-dir=.git "$target" | grep -F '—' || true)
if [ -n "$hits" ]; then
  echo "$hits" >&2
  echo "ERROR: Em dash found in a table row (see agents/writing.md#typography)." >&2
  status=1
fi

# 3. En dashes, curly quotes, and the ellipsis character are forbidden.
hits=$(grep -RFn -e '–' -e '‘' -e '’' -e '“' -e '”' -e '…' --include='*.md' --exclude-dir=.git "$target" || true)
if [ -n "$hits" ]; then
  echo "$hits" >&2
  echo "ERROR: En dash, curly quote, or ellipsis character found (see agents/writing.md#typography)." >&2
  status=1
fi

# 4. English contractions are forbidden outside writing.md.
pattern="\b(don|doesn|isn|aren|can|won|wasn|weren|hasn|haven|hadn|wouldn|couldn|shouldn|didn)'t\b"
pattern="$pattern|\b(it|that|here|there|what|who|let)'s\b"
pattern="$pattern|\b(I|we|you|they)'(m|ve|re|ll|d)\b"
hits=$(grep -RPn --include='*.md' --exclude='writing.md' --exclude-dir=.git "$pattern" "$target" || true)
if [ -n "$hits" ]; then
  echo "$hits" >&2
  echo "ERROR: English contraction found (see agents/writing.md#typography)." >&2
  status=1
fi

# 5. Em dashes, middle dots, and spaced vertical-bar separators are forbidden.
hits=$(grep -RFn -e '—' -e '·' --include='*.md' --exclude-dir=.git "$target" || true)
bars=$(grep -RPn --include='*.md' --exclude-dir=.git '\S \| \S' "$target" | grep -vP ':\s*[0-9]+:\s*\|' || true)
if [ -n "$hits$bars" ]; then
  [ -n "$hits" ] && echo "$hits" >&2
  [ -n "$bars" ] && echo "$bars" >&2
  echo "ERROR: Em dash, middle dot, or vertical-bar separator found (see agents/writing.md#typography)." >&2
  status=1
fi

if [ "$status" -eq 0 ]; then
  echo "prose-lint: OK ($target)"
fi
exit "$status"
