#!/usr/bin/env python3
"""Check relative links in the AI Security study guide and its indexes.

Scoped on purpose: the wider repository has pre-existing broken links in other
certification folders, so a repo-wide run would fail for reasons unrelated to
this guide. Add paths to DEFAULT_TARGETS as other folders are cleaned up.

Checks:
  - every relative link or image target resolves to an existing file or directory
  - root-absolute targets ("/foo") are reported, because GitHub cannot resolve them

Anchors are not validated; heading slugs are brittle and a renamed file is the
failure this check is meant to catch.

Usage:
  python3 scripts/check_links.py [path ...]
"""

from __future__ import annotations

import re
import sys
import urllib.parse
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent

DEFAULT_TARGETS = [
    "README.md",
    "ISC2 Certifications/README.md",
    "ISC2 Certifications/AI Security Certification",
]

# ](target) or ](<target>), optionally followed by a title.
LINK_RE = re.compile(r"\]\(\s*(<[^>]*>|[^)\s]+)(?:\s+[\"'][^\"']*[\"'])?\s*\)")
FENCE_RE = re.compile(r"^```.*?^```", re.MULTILINE | re.DOTALL)

SKIP_SCHEMES = ("http://", "https://", "mailto:", "tel:", "data:")


def markdown_files(target: Path) -> list[Path]:
    if target.is_file():
        return [target] if target.suffix == ".md" else []
    return sorted(p for p in target.rglob("*.md") if ".git" not in p.parts)


def strip_code_fences(text: str) -> str:
    """Blank fenced code so example links inside blocks are not checked."""
    return FENCE_RE.sub(lambda m: "\n" * m.group(0).count("\n"), text)


def check_file(path: Path) -> list[str]:
    errors: list[str] = []
    display = path.relative_to(REPO_ROOT)
    text = strip_code_fences(path.read_text(encoding="utf-8", errors="ignore"))

    for match in LINK_RE.finditer(text):
        raw = match.group(1).strip()
        if raw.startswith("<") and raw.endswith(">"):
            raw = raw[1:-1].strip()
        if not raw or raw.startswith("#"):
            continue
        if raw.lower().startswith(SKIP_SCHEMES):
            continue

        line = text.count("\n", 0, match.start()) + 1

        if raw.startswith("/"):
            errors.append(f"{display}:{line}: root-absolute link is not portable: {raw}")
            continue

        target_part = urllib.parse.unquote(raw.split("#", 1)[0])
        if not target_part:
            continue

        resolved = (path.parent / target_part).resolve()
        try:
            resolved.relative_to(REPO_ROOT.resolve())
        except ValueError:
            errors.append(f"{display}:{line}: link escapes the repository: {raw}")
            continue

        if not resolved.exists():
            errors.append(f"{display}:{line}: missing target: {raw}")

    return errors


def main(argv: list[str]) -> int:
    targets = [REPO_ROOT / t for t in (argv or DEFAULT_TARGETS)]
    files: list[Path] = []
    for target in targets:
        if not target.exists():
            print(f"error: target does not exist: {target}", file=sys.stderr)
            return 2
        files.extend(markdown_files(target))

    errors: list[str] = []
    for path in sorted(set(files)):
        errors.extend(check_file(path))

    if errors:
        print(f"Broken links found in {len(errors)} place(s):", file=sys.stderr)
        for error in errors:
            print(f"  {error}", file=sys.stderr)
        return 1

    print(f"Checked {len(set(files))} Markdown file(s); no broken relative links.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
