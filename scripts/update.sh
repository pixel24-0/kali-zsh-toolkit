#!/usr/bin/env bash
# update.sh — safe apt update/upgrade wrapper with a report and a log
#   --yes        no confirmation prompts (scripted use)
#   --no-color   plain output
#   -h, --help   this text
#
# Log: ~/.cache/kali-zsh-toolkit/update.log

set -u

USE_COLOR=0
[[ -t 1 ]] && USE_COLOR=1
ASSUME_YES=0
for a in "$@"; do
  case "$a" in
    --yes)      ASSUME_YES=1 ;;
    --no-color) USE_COLOR=0 ;;
    -h|--help)  sed -n '2,9p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $a (try --help)" >&2; exit 2 ;;
  esac
done

g() { if (( USE_COLOR )); then printf '\e[1;32m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
p() { if (( USE_COLOR )); then printf '\e[1;35m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
r() { if (( USE_COLOR )); then printf '\e[1;31m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }

LOG="${XDG_CACHE_HOME:-$HOME/.cache}/kali-zsh-toolkit/update.log"
mkdir -p -- "${LOG%/*}"

if [[ $EUID -ne 0 ]]; then
  if ! command -v sudo > /dev/null 2>&1; then
    echo "needs root: run 'sudo $(basename "$0")' (no sudo available)" >&2
    exit 1
  fi
fi
APT="apt-get"
if [[ $EUID -ne 0 ]]; then APT="sudo apt-get"; fi

ask() { # ask <question>  -> 0 only on explicit yes
  (( ASSUME_YES )) && return 0
  local reply
  read -r -p "$1 [y/N] " reply
  [[ "$reply" =~ ^[Yy]([Ee][Ss])?$ ]]
}

stamp="$(date '+%Y-%m-%d %H:%M:%S')"
echo "── kali-zsh-toolkit update — $stamp ──" | tee -a "$LOG"

echo "[$(g 1/4)] apt update"
$APT update -q | tee -a "$LOG" || { echo "apt update failed" | tee -a "$LOG"; exit 1; }

upgradable="$(apt list --upgradable 2>/dev/null | tail -n +2 | wc -l)"
echo "[$(g 2/4)] upgradable packages: $(p "$upgradable")"
if (( upgradable > 0 )); then
  apt list --upgradable 2>/dev/null | tail -n +2 | sed 's/^/  /' | head -n 15 | tee -a "$LOG"
  (( upgradable > 15 )) && echo "  ... and $(( upgradable - 15 )) more" | tee -a "$LOG"
  if ask "upgrade all ${upgradable} packages now?"; then
    $APT full-upgrade -y | tail -n 20 | tee -a "$LOG" \
      || { echo "upgrade failed" | tee -a "$LOG"; exit 1; }
    echo "[$(g 3/4)] upgrade done"
  else
    echo "upgrade skipped" | tee -a "$LOG"
  fi
else
  echo "system is up to date. $(g ✓)" | tee -a "$LOG"
fi

echo "[$(g 4/4)] housekeeping"
if ask "autoremove obsolete packages?"; then
  $APT autoremove -y 2>&1 | tail -n 5 | tee -a "$LOG"
fi
if command -v flatpak > /dev/null 2>&1 && flatpak remotes 2>/dev/null | grep -q .; then
  if ask "update flatpaks too?"; then
    flatpak update -y 2>&1 | tail -n 5 | tee -a "$LOG"
  fi
fi

echo "log: $LOG"
