#!/usr/bin/env bash
#
# install-skills.sh -- Install the motion/video/3D skill pack into Claude Code.
#
# Installs two kinds of skills:
#   1. Local skills in skills/<name>/SKILL.md (library guides written for this repo).
#   2. Upstream skill repos listed in skills/upstream.tsv, cloned at a pinned commit.
#
# Usage:
#   ./scripts/install-skills.sh                    # everything into ~/.claude/skills
#   ./scripts/install-skills.sh --dest .claude/skills   # project-level install
#   ./scripts/install-skills.sh --only gsap,remotion,three-js
#   ./scripts/install-skills.sh --local-only       # skip network clones
#   ./scripts/install-skills.sh --latest           # upstream HEAD instead of pinned commits
#   ./scripts/install-skills.sh --force            # overwrite existing skill folders
#   ./scripts/install-skills.sh --list
#
# Blender MCP also needs its server: run `uvx mcp-for-blender setup` (see skills/blender-mcp).

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="$ROOT/skills"
MANIFEST="$SKILLS_DIR/upstream.tsv"
DEST="${HOME}/.claude/skills"
ONLY=""
LOCAL_ONLY=0
LATEST=0
FORCE=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dest) DEST="$2"; shift 2 ;;
    --only) ONLY=",$2,"; shift 2 ;;
    --local-only) LOCAL_ONLY=1; shift ;;
    --latest) LATEST=1; shift ;;
    --force) FORCE=1; shift ;;
    --list)
      echo "Local skills:"; for d in "$SKILLS_DIR"/*/; do [[ -f "$d/SKILL.md" ]] && echo "  $(basename "$d")"; done
      echo "Upstream sources:"; grep -v '^#' "$MANIFEST" | awk -F'\t' 'NF{print "  "$1"  (github.com/"$2")"}'
      exit 0 ;;
    -h|--help) sed -n '3,19p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done

want() { [[ -z "$ONLY" || "$ONLY" == *",$1,"* ]]; }

mkdir -p "$DEST"
installed=0; skipped=0

copy_skill() { # src_dir name
  local src="$1" name="$2" target="$DEST/$2"
  if [[ -e "$target" && $FORCE -eq 0 ]]; then
    echo "  skip  $name (exists; --force to overwrite)"; skipped=$((skipped + 1)); return
  fi
  rm -rf "$target"
  mkdir -p "$target"
  (cd "$src" && tar --exclude=.git --exclude=node_modules -cf - .) | (cd "$target" && tar -xf -)
  echo "  ok    $name"; installed=$((installed + 1))
}

echo "Installing skills into $DEST"

echo "Local skills:"
for d in "$SKILLS_DIR"/*/; do
  name="$(basename "$d")"
  [[ -f "$d/SKILL.md" ]] || continue
  want "$name" || continue
  copy_skill "$d" "$name"
done

if [[ $LOCAL_ONLY -eq 0 ]]; then
  WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
  while IFS=$'\t' read -r src repo commit path mode; do
    [[ -z "$src" || "$src" == \#* ]] && continue
    want "$src" || { [[ -n "$ONLY" ]] && continue; }
    echo "Upstream: $src (github.com/$repo)"
    dir="$WORK/$src"
    if [[ $LATEST -eq 1 ]]; then
      git clone -q --depth 1 "https://github.com/$repo" "$dir" || { echo "  FAIL  clone $repo" >&2; continue; }
    else
      git init -q "$dir"
      git -C "$dir" remote add origin "https://github.com/$repo"
      if ! git -C "$dir" fetch -q --depth 1 origin "$commit"; then echo "  FAIL  fetch $repo@$commit" >&2; continue; fi
      git -C "$dir" checkout -q FETCH_HEAD
    fi
    if [[ "$mode" == "self" ]]; then
      copy_skill "$dir" "$src"
    else
      for s in "$dir/$path"/*/; do
        [[ -f "$s/SKILL.md" ]] || continue
        copy_skill "$s" "$(basename "$s")"
      done
    fi
  done < "$MANIFEST"
fi

echo "Done: $installed installed, $skipped skipped. Restart Claude Code to load new skills."
