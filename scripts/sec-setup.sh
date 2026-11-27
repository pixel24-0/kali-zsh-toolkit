#!/usr/bin/env bash
# sec-setup.sh — Kali package-group manager + basic hardening checklist.
# ONLY installs official Kali/Debian metapackages from the standard repos —
# this script ships no tools itself, it automates `apt install`.
#
#   sec-setup.sh                       list available groups
#   sec-setup.sh --install GROUP       install a group's metapackages
#   sec-setup.sh --hardening           install + enable ufw/fail2ban basics
#   sec-setup.sh --dry-run             show what --install would do
#   sec-setup.sh --yes                 skip confirmation prompts
#   sec-setup.sh --no-color            plain output

set -u

USE_COLOR=0
[[ -t 1 ]] && USE_COLOR=1
DRYRUN=0
ASSUME_YES=0
GROUP=""
HARDENING=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --install)  GROUP="$2"; shift 2 ;;
    --hardening) HARDENING=1; shift ;;
    --dry-run)  DRYRUN=1; shift ;;
    --yes)      ASSUME_YES=1; shift ;;
    --no-color) USE_COLOR=0; shift ;;
    -h|--help)  sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $1 (try --help)" >&2; exit 2 ;;
  esac
done

g() { if (( USE_COLOR )); then printf '\e[1;32m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
p() { if (( USE_COLOR )); then printf '\e[1;35m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
y() { if (( USE_COLOR )); then printf '\e[1;33m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }

# Official Kali metapackage groups (https://www.kali.org/docs/general-use/metapackages/)
declare -A PKG_GROUPS=(
  [top10]="kali-tools-top10                       the 10 most used tools"
  [recon]="kali-tools-information-gathering       OSINT / info-gathering suite"
  [vuln]="kali-tools-vulnerability                vulnerability scanners"
  [web]="kali-tools-web                           web-app assessment suite"
  [passwords]="kali-tools-passwords               offline/online password tools"
  [wifi]="kali-tools-wireless                     802.11 / BLE / SDR suite"
  [forensics]="kali-tools-forensics              digital forensics suite"
  [crypto]="kali-tools-crypto-stego               crypto & stego suite"
)
declare -A HARDENING_PKGS=( [ufw]="host firewall" [fail2ban]="brute-force protection" )

if [[ -z "$GROUP" && $HARDENING -eq 0 ]]; then
  echo
  echo "$(p "kali-zsh-toolkit package groups")"
  echo "  usage: $(basename "$0") --install GROUP | --hardening [--dry-run] [--yes]"
  echo
  for k in top10 recon vuln web passwords wifi forensics crypto; do
    printf '  %-12s %s\n' "$(g "$k")" "${PKG_GROUPS[$k]#* }"
  done
  echo
  echo "  hardening:  $(g "--hardening") installs ufw + fail2ban (stock Debian packages)"
  echo
  exit 0
fi

APT="apt-get"
if [[ $EUID -ne 0 ]]; then
  if command -v sudo > /dev/null 2>&1; then APT="sudo apt-get"; else
    echo "needs root: run 'sudo $(basename "$0") ...'" >&2; exit 1
  fi
fi

confirm() { (( ASSUME_YES || DRYRUN )) && return 0; local r; read -r -p "$1 [y/N] " r; [[ "$r" =~ ^[Yy] ]]; }

if [[ -n "$GROUP" ]]; then
  if [[ -z "${PKG_GROUPS[$GROUP]:-}" ]]; then
    echo "unknown group: $GROUP (run without --install to list)" >&2
    exit 2
  fi
  pkgs="${PKG_GROUPS[$GROUP]%% *}"
  echo "$(p "group $GROUP →") $pkgs"
  if (( DRYRUN )); then
    echo "  dry run: $APT install -y $pkgs"
  else
    confirm "install $pkgs?" || { echo "aborted"; exit 0; }
    $APT install -y $pkgs || exit 1
    echo "$(g "done") — $GROUP tools installed"
  fi
fi

if (( HARDENING )); then
  echo "$(p "hardening:") ufw, fail2ban (stock packages)"
  if (( DRYRUN )); then
    echo "  dry run: $APT install -y ufw fail2ban + enable services"
    exit 0
  fi
  confirm "install and enable ufw + fail2ban?" || { echo "aborted"; exit 0; }
  $APT install -y ufw fail2ban || exit 1
  systemctl enable --now fail2ban 2>/dev/null || true
  echo
  for pkg in "${!HARDENING_PKGS[@]}"; do
    printf '  %-10s %s\n' "$(g "$pkg")" "${HARDENING_PKGS[$pkg]}"
  done
  echo
  echo "$(y "manual firewall steps (review before running):")"
  echo "  sudo ufw default deny incoming"
  echo "  sudo ufw default allow outgoing"
  echo "  sudo ufw allow 22/tcp          # keep SSH reachable"
  echo "  sudo ufw enable"
  echo
  echo "  config files: /etc/fail2ban/jail.local  (create to override defaults)"
  echo "$(g "note:") enabling ufw without allow rules can cut your access — review the list above."
fi
