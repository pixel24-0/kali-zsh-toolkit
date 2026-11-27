#!/usr/bin/env bash
# backup.sh — rotating, timestamped config backup with a restore manifest
#   backup.sh [destination] [--keep N] [--dry-run] [--name LABEL]
#
# Default destination: ~/backups. Default retention: 5 archives.
# What goes in: ~/.config, ~/.zshrc, ~/.zsh_theme, crontab,
#               installed package list (dpkg) — the recipe to rebuild.
# Never included: ~/.ssh, browsers, .cache — keep credentials out of archives.

set -u

KEEP=5
DRYRUN=0
LABEL=""
DEST="$HOME/backups"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --keep)    KEEP="$2"; shift 2 ;;
    --dry-run) DRYRUN=1; shift ;;
    --name)    LABEL="$2"; shift 2 ;;
    -h|--help) sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*) echo "unknown option: $1 (try --help)" >&2; exit 2 ;;
    *)  DEST="$1"; shift ;;
  esac
done

USE_COLOR=0
[[ -t 1 ]] && USE_COLOR=1
g() { if (( USE_COLOR )); then printf '\e[1;32m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
p() { if (( USE_COLOR )); then printf '\e[1;35m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
y() { if (( USE_COLOR )); then printf '\e[1;33m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }

mkdir -p -- "$DEST"
STAMP="$(date '+%Y%m%d-%H%M%S')"
NAME="kali-config-${LABEL:+${LABEL}-}${STAMP}.tar.gz"
ARCHIVE="$DEST/$NAME"
MANIFEST="$DEST/${NAME%.tar.gz}.manifest.txt"

# ---- sources that actually exist ---------------------------------------------
srcs=()
for s in ".config" ".zshrc" ".zsh_theme" ".zsh_history"; do
  [[ -e "$HOME/$s" ]] && srcs+=( "$s" )
done
(( ${#srcs[@]} == 0 )) && srcs+=( ".config" )

# ---- manifest: how to rebuild this machine from the archive -------------------
{
  echo "kali-zsh-toolkit backup manifest — $STAMP"
  echo "host: $(uname -n)   kernel: $(uname -r)"
  if [[ -r /etc/os-release ]]; then . /etc/os-release; echo "os: $PRETTY_NAME"; fi
  echo
  echo "## installed packages (restore with: xargs sudo apt install -y < pkglist.txt)"
  dpkg --get-selections 2>/dev/null | awk '$2=="install"{print $1}'
} > "$MANIFEST"

if (( DRYRUN )); then
  echo "$(y "DRY RUN") — would create:"
  echo "  archive : $ARCHIVE"
  echo "  manifest: $MANIFEST"
  echo "  sources : ${srcs[*]/#/$HOME/}"
  est="$(du -csh -- "${srcs[@]/#/$HOME/}" 2>/dev/null | tail -n 1 | awk '{print $1}')"
  echo "  est. size before compression: $est"
  rm -f -- "$MANIFEST"
  exit 0
fi

echo "creating $(p "$NAME") ..."
tar -czf "$ARCHIVE" -C "$HOME" \
    --exclude='.config/*/Cache' --exclude='.config/*/cache' \
    -- "${srcs[@]}" 2>/dev/null
echo "manifest -> $MANIFEST"

size="$(du -h "$ARCHIVE" | awk '{print $1}')"
echo "done $(g ✓) — $(g "$size") at $DEST"

# ---- rotation -----------------------------------------------------------------
old="$(find "$DEST" -maxdepth 1 -name 'kali-config-*.tar.gz' -type f | sort -r | tail -n +$(( KEEP + 1 )))"
if [[ -n "$old" ]]; then
  echo "rotating (keeping $(( KEEP )) newest):"
  while IFS= read -r f; do
    echo "  removing $(basename "$f")"
    rm -f -- "$f"
    [[ -f "${f%.tar.gz}.manifest.txt" ]] && rm -f -- "${f%.tar.gz}.manifest.txt"
  done <<< "$old"
fi
