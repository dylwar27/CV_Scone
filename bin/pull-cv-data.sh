#!/usr/bin/env bash
# Sync public CV data from the CV database (YAML archive) into _data/.
#
# The source of truth lives OUTSIDE this repo. GitHub Pages builds in safe mode
# and will not follow symlinks, so instead of symlinking we copy a curated
# allowlist of YAML files in as real, committable text. Re-run this whenever you
# want to refresh the published site from the database ("pull").
#
# PRIVACY (this repo is PUBLIC):
#   life.yml is intentionally EXCLUDED. It holds sensitive, draft-status family
#   entries and has NO working visibility filter. Do not add it to PUBLIC_FILES
#   without first stripping the sensitive entries. A .gitignore entry and the
#   guard at the bottom of this script are the backstops.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# The database is the CV Database Google Sheet (live since 2026-12-04). Its YAML
# export, the archive, lives in ~/Curriculum Vitae/Career/database/data (repo
# dylwar27/curriculum-vitae). Override with CV_DB=. Falls back to the old sibling
# layout (../database/data) if that path is absent.
SRC="${CV_DB:-$HOME/Curriculum Vitae/Career/database/data}"
if [ ! -d "$SRC" ] && [ -d "$REPO_ROOT/../database/data" ]; then
  SRC="$(cd "$REPO_ROOT/.." && pwd)/database/data"
fi
DEST="$REPO_ROOT/_data"

# Explicit allowlist — anything NOT listed here never reaches the public repo,
# so new (possibly sensitive) files added to the database later won't auto-ship.
PUBLIC_FILES=(profile.yml roles.yml bullets.yml projects.yml education.yml skills.yml taxonomies.yml)

if [ ! -d "$SRC" ]; then
  echo "ERROR: source database not found at: $SRC" >&2
  exit 1
fi

# First run: _data is a symlink to the database. Replace it with a real dir.
if [ -L "$DEST" ]; then
  echo "Removing legacy _data symlink"
  rm "$DEST"
fi
mkdir -p "$DEST"

for f in "${PUBLIC_FILES[@]}"; do
  if [ -f "$SRC/$f" ]; then
    # Strip editorial / private fields that never render (notes, source, star,
    # and the basics email/phone). 2026-09-08: roles.yml carries a SENSITIVE
    # `notes:` on role.crfw-archive-lead and this repo is public. Text-level so
    # the source file's comments survive.
    python3 - "$SRC/$f" "$DEST/$f" <<'PY'
import re, sys
src, dst = sys.argv[1], sys.argv[2]
out, skip_indent = [], None
for line in open(src, encoding="utf-8"):
    m = re.match(r"^( +)(notes|source|star|email|phone):", line)
    if m and len(m.group(1)) in (2, 4):   # top-level entries (2) and nested lists like profile summaries (4)
        skip_indent = len(m.group(1))
        continue
    if skip_indent is not None:
        if (line.startswith(" " * (skip_indent + 2)) and line.strip() != "") or line.strip() == "":
            continue
        skip_indent = None
    out.append(line)
text = "".join(out)
# 2026-11-03: drop whole entries marked `visibility: private` (e.g. a clinical
# bullet Dyl keeps for résumés only). The site templates also skip them, but
# this repo is public, so they must not land in _data/ at all.
blocks = re.split(r"(?m)^(?=- id: )", text)
kept = [b for b in blocks if not re.search(r"(?m)^  visibility: private\s*$", b)]
dropped = len(blocks) - len(kept)
if dropped:
    print(f"  dropped {dropped} private entr{'y' if dropped == 1 else 'ies'} from {dst.split('/')[-1]}")
text = "".join(kept)
try:                                   # refuse to write a file Jekyll could not parse
    import yaml
    yaml.safe_load(text)
except ImportError:
    pass
open(dst, "w", encoding="utf-8").write(text)
PY
    echo "synced  $f (editorial fields stripped)"
  else
    echo "WARN: $SRC/$f missing, skipped" >&2
  fi
done

# Backstop: refuse to leave sensitive Life data in the published tree.
if [ -f "$DEST/life.yml" ]; then
  echo "ERROR: life.yml present in _data (sensitive) — removing." >&2
  rm "$DEST/life.yml"
fi

echo "Done. Synced ${#PUBLIC_FILES[@]} files into _data/"
