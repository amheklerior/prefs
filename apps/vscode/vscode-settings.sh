#!/usr/bin/env bash
set -euo pipefail

REPO_SETTINGS="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/settings.json"
VSCODE_USER_DIR="$HOME/Library/Application Support/Code/User"
LIVE_SETTINGS="$VSCODE_USER_DIR/settings.json"

# VS Code settings are JSONC: strip full-line `//` comments and trailing commas
# so jq can parse them. Mid-line `//` is left untouched (e.g. URLs in values).
to_json() {
  grep -v '^[[:space:]]*//' "$1" | perl -0777 -pe 's/,(\s*[}\]])/$1/g'
}

mkdir -p "$VSCODE_USER_DIR"

if [[ ! -e "$LIVE_SETTINGS" ]]; then
  cp "$REPO_SETTINGS" "$LIVE_SETTINGS"
  exit 0
fi

tmp="$(mktemp "$VSCODE_USER_DIR/settings.json.XXXXXX")"
trap 'rm -f "$tmp"' EXIT

# merge the live settings with the repo ones.
if ! jq -n \
  --slurpfile live <(to_json "$LIVE_SETTINGS") \
  --slurpfile repo <(to_json "$REPO_SETTINGS") \
  '($live[0] // {}) * $repo[0]' >"$tmp"; then
  echo "error: failed to parse $LIVE_SETTINGS or $REPO_SETTINGS (nothing changed)" >&2
  exit 1
fi

chmod 644 "$tmp"
mv "$tmp" "$LIVE_SETTINGS"
