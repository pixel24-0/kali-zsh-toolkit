#!/usr/bin/env bash
# uninstall.sh — remove kali-zsh-toolkit and restore your previous ~/.zshrc
#   ./uninstall.sh            interactive (asks before each step)
#   ./uninstall.sh --yes      no questions
#   ./uninstall.sh --dry-run  show the plan

set -u

ASSUME_YES=0
DRYRUN=0
for a in "$@"; do
  case "$a" in
    --yes) ASSUME_YES=1 ;;
    --dry-run) DRYRUN=1 ;;
    -h|--help) sed -n '2,5p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $a" >&2; exit 2 ;;
  esac
done

USE_COLOR=0
[[ -t 1 ]] && USE_COLOR=1
g() { if (( USE_COLOR )); then printf '\e[1;32m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
y() { if (( USE_COLOR )); then printf '\e[1;33m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }

DEST="$HOME/.config/kali-zsh-toolkit"
ask() { (( ASSUME_YES || DRYRUN )) && return 0; local r; read -r -p "$1 [y/N] " r; [[ "$r" =~ ^[Yy] ]]; }
run() { # run <command-string> — print the plan in dry-run mode, else execute
  if (( DRYRUN )); then echo "  would: $1"; else eval "$1"; fi
}

echo
if (( DRYRUN )); then echo "$(y "DRY RUN")"; else echo "$(y "uninstalling kali-zsh-toolkit")"; fi

# 1) restore newest .zshrc backup
newest="$(ls -1t "$HOME"/.zshrc.bak.* 2>/dev/null | head -n 1)"
if [[ -n "$newest" ]]; then
  if ask "restore $newest as ~/.zshrc?"; then
    echo "[$(g 1/3)] restoring $(basename "$newest")"
    run 'cp -p "'"$newest"'" "$HOME/.zshrc"'
  else
    echo "[$(g 1/3)] keeping current ~/.zshrc (it still references the toolkit!)"
  fi
else
  echo "[$(g 1/3)] no ~/.zshrc.bak.* found — toolkit loader stays but will fail gracefully"
fi

# 2) remove script symlinks
echo "[$(g 2/3)] removing ~/.local/bin symlinks"
for f in "$DEST"/scripts/*.sh; do
  [[ -e "$f" ]] || continue
  name="$(basename "$f" .sh)"
  run 'rm -f "$HOME/.local/bin/'"$name"'"'
done

# 3) remove the toolkit copy
if [[ -d "$DEST" ]]; then
  if ask "remove $DEST?"; then
    echo "[$(g 3/3)] removing $DEST"
    run 'rm -rf "$DEST"'
  else
    echo "[$(g 3/3)] kept $DEST"
  fi
fi

echo
echo "$(g "done ✓") — history (~/.zsh_history) and backups were kept"
echo "  start a fresh shell: exec zsh"
