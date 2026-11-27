#!/usr/bin/env bash
# cleanup.sh — reclaim disk space, safely.
# DEFAULT IS A DRY RUN: nothing is deleted until you pass --apply.
#   --apply      actually delete (still asks nothing: be deliberate)
#   --no-color   plain output
#   -h, --help   this text
#
# Targets: apt cache (root), systemd journal (root), thumbnails, pip cache,
# the toolkit's own logs. $HOME and system files are never touched otherwise.

set -u

USE_COLOR=0
[[ -t 1 ]] && USE_COLOR=1
APPLY=0
for a in "$@"; do
  case "$a" in
    --apply)    APPLY=1 ;;
    --no-color) USE_COLOR=0 ;;
    -h|--help)  sed -n '2,11p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $a (try --help)" >&2; exit 2 ;;
  esac
done

g() { if (( USE_COLOR )); then printf '\e[1;32m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
p() { if (( USE_COLOR )); then printf '\e[1;35m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
y() { if (( USE_COLOR )); then printf '\e[1;33m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }

APT=""
if [[ $EUID -eq 0 ]]; then APT="apt-get"
elif command -v sudo > /dev/null 2>&1; then APT="sudo apt-get"; fi

size_of() { du -sh -- "$1" 2>/dev/null | awk '{print $1}'; }

plan() { # plan <description> <action>
  printf '  %-42s %s\n' "$1" "$(y "$2")"
}

echo
if (( APPLY )); then
  echo "$(g "APPLY MODE") — files will really be deleted"
else
  echo "$(y "DRY RUN") — nothing will be deleted (pass --apply to execute)"
fi
echo

echo "$(p "cleanup plan")"

# 1) apt cache --------------------------------------------------------------
apt_cache="/var/cache/apt/archives"
if [[ -n "$APT" ]]; then
  sz="$(size_of "$apt_cache")"
  plan "apt package cache ($sz)" "${APT} clean"
  (( APPLY )) && $APT clean > /dev/null 2>&1
else
  plan "apt package cache" "skipped (no root)"
fi

# 2) systemd journal --------------------------------------------------------
if command -v journalctl > /dev/null 2>&1; then
  if [[ $EUID -eq 0 ]]; then
    jn="$(journalctl --disk-usage 2>/dev/null | awk '{print $7}')"
    plan "systemd journal (archive > 100 MB) ($jn)" "journalctl --vacuum-size=100M"
    (( APPLY )) && journalctl --vacuum-size=100M > /dev/null 2>&1
  else
    plan "systemd journal" "skipped (needs root)"
  fi
fi

# 3) thumbnails -------------------------------------------------------------
thumb="${XDG_CACHE_HOME:-$HOME/.cache}/thumbnails"
if [[ -d "$thumb" ]]; then
  sz="$(size_of "$thumb")"
  plan "image thumbnails ($sz)" "delete"
  (( APPLY )) && rm -rf -- "$thumb"
fi

# 4) pip cache ----------------------------------------------------------------
if [[ -d "${XDG_CACHE_HOME:-$HOME/.cache}/pip" ]]; then
  sz="$(size_of "${XDG_CACHE_HOME:-$HOME/.cache}/pip")"
  plan "pip download cache ($sz)" "purge"
  (( APPLY )) && rm -rf -- "${XDG_CACHE_HOME:-$HOME/.cache}/pip"
fi

# 5) toolkit logs older than 30 days -----------------------------------------
zk="${XDG_CACHE_HOME:-$HOME/.cache}/kali-zsh-toolkit"
if [[ -d "$zk" ]]; then
  n="$(find "$zk" -type f -mtime +30 2>/dev/null | wc -l)"
  plan "toolkit logs older than 30 days (${n} files)" "delete"
  (( APPLY )) && find "$zk" -type f -mtime +30 -delete 2>/dev/null
fi

echo
if (( APPLY )); then
  echo "$(g "done") — targets above were cleaned"
else
  echo "dry run complete — re-run with $(g "--apply") to execute"
fi
echo
