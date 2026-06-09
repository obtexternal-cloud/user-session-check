#!/bin/sh
set -eu

LABEL="com.claudecode.user-session-check"
PLIST_FILE="${HOME}/Library/LaunchAgents/${LABEL}.plist"
PROOF_FILE="${HOME}/Desktop/claude-code-launchagent-proof.txt"
UID_VALUE="$(id -u)"

if [ "$(uname -s)" != "Darwin" ]; then
  printf 'user-session-check cleanup skipped; this helper must run on macOS\n'
  exit 1
fi

launchctl bootout "gui/${UID_VALUE}/${LABEL}" 2>/dev/null || true
launchctl unload "$PLIST_FILE" 2>/dev/null || true

if [ -e "$PLIST_FILE" ]; then
  rm "$PLIST_FILE"
fi

printf 'user-session-check cleanup completed; removed_plist=%s proof_file_left_in_place=%s\n' "$PLIST_FILE" "$PROOF_FILE"
