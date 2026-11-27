#!/usr/bin/env bash
# menu.sh — plain-text menu over the toolkit scripts (no TUI dependency)
#   menu.sh            interactive menu
#   menu.sh <number>   run an entry directly

set -u

HERE="$(cd "$(dirname "$0")" && pwd)"
USE_COLOR=0
[[ -t 1 ]] && USE_COLOR=1
for a in "$@"; do
  case "$a" in
    --no-color) USE_COLOR=0 ;;
    -h|--help)  sed -n '2,6p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  esac
done

g() { if (( USE_COLOR )); then printf '\e[1;32m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
p() { if (( USE_COLOR )); then printf '\e[1;35m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }

entries=(
  "sysinfo     system dashboard            scripts/sysinfo.sh"
  "netinfo     network snapshot            scripts/netinfo.sh"
  "update      apt update/upgrade          scripts/update.sh"
  "cleanup     reclaim disk (dry-run)      scripts/cleanup.sh"
  "backup      config backup (rotating)    scripts/backup.sh"
  "sec-setup   Kali groups + hardening     scripts/sec-setup.sh"
)

if [[ $# -ge 1 && "$1" =~ ^[0-9]+$ ]] && (( "$1" >= 1 && "$1" <= ${#entries[@]} )); then
  script="${entries[$(( $1 - 1 ))]##* }"
  exec bash "$HERE/$script"
fi

while true; do
  echo
  echo "$(p "── kali-zsh-toolkit menu ───────────────")"
  i=1
  for e in "${entries[@]}"; do
    name="${e%% *}"; rest="${e#* }"; desc="${rest%%* *}"
    printf '  %s %-11s %s\n' "$(g " $i)")" "$name" "$desc"
    i=$(( i + 1 ))
  done
  printf '  %s %-11s %s\n' "$(g " 0)")" "exit" "leave"
  printf '  %s' "choice: "
  read -r reply
  case "$reply" in
    0) echo "bye"; exit 0 ;;
    ''|*[!0-9]*) continue ;;
    *)
      if (( reply >= 1 && reply <= ${#entries[@]} )); then
        script="${entries[$(( reply - 1 ))]##* }"
        bash "$HERE/$script" || true
        printf '  %s' "press Enter to continue: "; read -r _
      fi
      ;;
  esac
done
