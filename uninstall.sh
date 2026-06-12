#!/usr/bin/env sh
set -eu

APP_NAME="postman-extract"
TARGET="${HOME}/.local/bin/${APP_NAME}"

printf '\n🧹 Uninstalling %s...\n' "$APP_NAME"

if [ -f "$TARGET" ]; then
  rm -f "$TARGET"
  printf '✅ Removed: %s\n' "$TARGET"
else
  FOUND="$(command -v "$APP_NAME" 2>/dev/null || true)"
  if [ -n "$FOUND" ]; then
    printf '⚠️  Found %s at: %s\n' "$APP_NAME" "$FOUND"
    printf 'Remove manually if needed:\n'
    printf '   rm "%s"\n' "$FOUND"
  else
    printf 'ℹ️  %s was not found. Nothing to remove.\n' "$APP_NAME"
  fi
fi

printf 'Done.\n\n'
