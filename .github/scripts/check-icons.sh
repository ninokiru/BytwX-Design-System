#!/usr/bin/env bash
# Icon naming convention check (M2.6 §2): <category>-<object>[-<variant>].
# Categories: sys, app, nav, act, st, file, hw, set
set -euo pipefail

DIR="${1:-icons/src}"
fail=0
count=0

for f in "$DIR"/*.svg; do
  name=$(basename "$f" .svg)
  count=$((count + 1))
  if ! echo "$name" | grep -Eq '^(sys|app|nav|act|st|file|hw|set)-[a-z0-9]+(-[a-z0-9]+)*$'; then
    echo "::error::icon name violates M2.6 convention: $name"
    fail=1
  fi
done

if [ "$count" -eq 0 ]; then
  echo "::error::no icons found in $DIR"
  fail=1
fi

echo "icon check: $count icons, naming ok=$([ $fail -eq 0 ] && echo true || echo false)"
exit $fail
