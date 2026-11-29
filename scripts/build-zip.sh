#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
SKILL=academic-research-lite
[ -f "$SKILL/SKILL.md" ] || { echo "missing $SKILL/SKILL.md" >&2; exit 1; }
NAME=$(sed -n 's/^name:[[:space:]]*//p' "$SKILL/SKILL.md" | head -1 | tr -d '[:space:]')
[ "$NAME" = "$SKILL" ] || { echo "name '$NAME' != folder '$SKILL'" >&2; exit 1; }
ruby -ryaml -e 'YAML.safe_load(File.read(ARGV[0]).split(/^---$/)[1])' "$SKILL/SKILL.md" || { echo "invalid YAML frontmatter" >&2; exit 1; }
rm -rf dist && mkdir dist
zip -r "dist/$SKILL.zip" "$SKILL" -x "*.DS_Store"
SIZE=$(wc -c < "dist/$SKILL.zip" | tr -d ' ')
echo "size: $SIZE bytes"
unzip -l "dist/$SKILL.zip"
[ "$SIZE" -le 5242880 ] || { echo "ZIP over 5 MB" >&2; exit 1; }
