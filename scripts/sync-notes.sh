#!/bin/bash
# Pulls latest notes from remote and displays them at session start

git pull --quiet origin main 2>/dev/null || git pull --quiet origin master 2>/dev/null || true

NOTES=$(ls notes/*.md 2>/dev/null)
if [ -z "$NOTES" ]; then
  exit 0
fi

echo "=== NOTAS DO TELEMOVEL ==="
for f in notes/*.md; do
  [ -f "$f" ] || continue
  echo ""
  echo "--- $f ---"
  cat "$f"
  echo ""
done
echo "========================="
