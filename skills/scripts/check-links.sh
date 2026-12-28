#!/usr/bin/env bash
set -euo pipefail

# Verify that every relative Markdown link inside skills/ resolves to a real
# file in the repository.
# Usage: bash skills/scripts/check-links.sh [skills_dir]

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skills_dir="${1:-$(cd "$script_dir/.." && pwd)}"

python3 - "$skills_dir" <<'PY'
import os
import re
import sys
from pathlib import Path

skills_root = Path(sys.argv[1]).resolve()
if not skills_root.is_dir():
    print(f"ERROR: Directory not found: {skills_root}", file=sys.stderr)
    sys.exit(1)

link_re = re.compile(r'!?\[[^\]]*\]\(([^)\s]+)(?:\s+"[^"]*")?\)')
fence_re = re.compile(r"^\s*(```|~~~)")
inline_code_re = re.compile(r"`[^`]*`")

checked = 0
errors = []

for md_file in sorted(skills_root.rglob("*.md")):
    in_fence = False
    lines = md_file.read_text(encoding="utf-8").splitlines()
    for lineno, line in enumerate(lines, start=1):
        if fence_re.match(line):
            in_fence = not in_fence
            continue
        if in_fence:
            continue
        cleaned = inline_code_re.sub("", line)
        for match in link_re.finditer(cleaned):
            raw_target = match.group(1)
            if raw_target.startswith(("http://", "https://", "mailto:", "#")):
                continue
            path_part = raw_target.split("#", 1)[0]
            if not path_part:
                continue
            checked += 1
            resolved = (md_file.parent / path_part).resolve()
            if not resolved.exists():
                rel_src = os.path.relpath(md_file, skills_root.parent)
                errors.append(f"{rel_src}:{lineno}: broken link -> {raw_target}")

if errors:
    for err in errors:
        print(err, file=sys.stderr)
    print(f"ERROR: {len(errors)} broken link(s) found.", file=sys.stderr)
    sys.exit(1)

print(f"check-links: OK ({checked} relative links verified under {skills_root})")
PY
