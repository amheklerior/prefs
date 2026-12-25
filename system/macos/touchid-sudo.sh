#!/usr/bin/env bash

# ------------------------------------------------------------------------------
# TOUCH ID FOR SUDO
# ------------------------------------------------------------------------------
# Enables Touch ID for sudo authentication. Uses /etc/pam.d/sudo_local, which is
# included by macOS and survives system updates (unlike /etc/pam.d/sudo).
#
# NOTE: only enable it on systems where Touch ID hardware is present, skip on
#   machines without it (e.g. Mac mini with a third-party keyboard).
# NOTE: run on demand, once per machine (it's idempotent): it needs sudo.
#
# ------------------------------------------------------------------------------

set -euo pipefail

if [[ -t 1 ]]; then
  readonly GREY='\033[0;37m'
  readonly RESET='\033[0m'
else
  readonly GREY='' RESET=''
fi

log() { echo -e "${GREY}[TOUCH ID] $*${RESET}"; }

PAM_TID_LINE="auth       sufficient     pam_tid.so"
# NOTE: match only an active (uncommented) line, as the macOS template ships it
#   commented out (`#auth sufficient pam_tid.so`).
PAM_TID_ACTIVE='^[[:space:]]*auth[[:space:]]+sufficient[[:space:]]+pam_tid\.so'
SUDO_LOCAL="/etc/pam.d/sudo_local"

# NOTE: `grep >/dev/null` rather than `grep -q`: with pipefail, `-q` exits on the
#   first match and `hidutil` dies of SIGPIPE, which fails the whole pipeline.
if ! hidutil list 2>/dev/null | grep -i "Apple Internal Keyboard" >/dev/null; then
  log "Touch ID hardware not detected, skipping."
  exit 0
fi

# create the `sudo_local` file if doesn't exist (use the template if present)
if [[ ! -f "$SUDO_LOCAL" && -f "${SUDO_LOCAL}.template" ]]; then
  log "$SUDO_LOCAL file not found. Creating it from template..."
  sudo cp "${SUDO_LOCAL}.template" "$SUDO_LOCAL"
elif [[ ! -f "$SUDO_LOCAL" ]]; then
  log "$SUDO_LOCAL file not found. Creating it from scratch..."
  sudo touch "$SUDO_LOCAL"
fi

# add touch-id authorization for sudo rights
if grep -qE "$PAM_TID_ACTIVE" "$SUDO_LOCAL"; then
  log "Touch ID already enabled for sudo."
else
  echo "$PAM_TID_LINE" | sudo tee -a "$SUDO_LOCAL" >/dev/null
  log "Touch ID for sudo enabled."
fi
