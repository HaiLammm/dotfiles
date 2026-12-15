#!/usr/bin/env bash

MIN_WIDTH=80
CURRENT_WIDTH=$(tmux display -p '#{client_width}')

if [ "$CURRENT_WIDTH" -lt "$MIN_WIDTH" ]; then
  echo ""
  exit 0
fi

CURRENT_MONTH=$(date +%y%m)
LATEST_FILE=~/Documents/git/scratch/todo_${CURRENT_MONTH}.md

if [ -z "$LATEST_FILE" ]; then
  echo "📂 No todo file found."
  exit 0
fi

in_progress=()
while IFS= read -r line; do
  in_progress+=("$line")
done < <(awk '/^- \[[-\/~]\] / {sub(/^- \[[-\/~]\] /, ""); print}' "$LATEST_FILE")

if [ "${#in_progress[@]}" -gt 0 ]; then
  echo "🔥 ${in_progress[0]}"
  exit 0
fi

todos=()
while IFS= read -r line; do
  todos+=("$line")
done < <(awk '/^- \[ \] / {sub(/^- \[ \] /, ""); print}' "$LATEST_FILE")

if [ "${#todos[@]}" -eq 0 ]; then
  echo "🎧 All done!"
else
  echo "⏰ ${todos[0]}"
fi
