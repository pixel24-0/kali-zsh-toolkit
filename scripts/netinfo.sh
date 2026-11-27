#!/usr/bin/env bash
# netinfo.sh — network snapshot: interfaces, gateway, DNS, public IP, ports
# Public-IP lookups are optional and time-bounded; everything else is offline.
#   --no-color   force plain text
#   --color      force colours
#   --fast       skip public-IP lookups and the gateway ping

set -u

USE_COLOR=0
[[ -t 1 ]] && USE_COLOR=1
FAST=0
for a in "$@"; do
  case "$a" in
    --no-color) USE_COLOR=0 ;;
    --color)    USE_COLOR=1 ;;
    --fast)     FAST=1 ;;
    -h|--help)
      sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'
      exit 0 ;;
    *) echo "unknown option: $a (try --help)" >&2; exit 2 ;;
  esac
done

g() { if (( USE_COLOR )); then printf '\e[1;32m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
p() { if (( USE_COLOR )); then printf '\e[1;35m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
c() { if (( USE_COLOR )); then printf '\e[1;36m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }

hdr() { printf '\n%s\n' "$(p "── $1 ───────────────────────────")"; }

hdr "interfaces"
if ip -brief -color address show 2>/dev/null; then :; else ip -brief address show; fi

hdr "default gateway"
gw="$(ip route show default 2>/dev/null | head -n 1)"
if [[ -n "$gw" ]]; then
  echo "  $gw"
  if (( ! FAST )); then
    gwip="$(awk '{print $3}' <<< "$gw")"
    if ping -c 1 -W 2 -q "$gwip" > /dev/null 2>&1; then
      echo "  reachability: $(g "OK ($gwip answers)")"
    else
      echo "  reachability: no ICMP reply from $gwip (may be blocked)"
    fi
  fi
else
  echo "  no default route"
fi

hdr "dns servers"
awk '/^nameserver/ {printf "  %s\n", $2}' /etc/resolv.conf 2>/dev/null | head -n 4
[[ -s /etc/resolv.conf ]] || echo "  /etc/resolv.conf not readable"

if (( ! FAST )); then
  hdr "public addresses (5 s timeout each)"
  v4="$(curl -4 -sS -m 5 https://api.ipify.org 2>/dev/null)"
  v6="$(curl -6 -sS -m 5 https://api6.ipify.org 2>/dev/null)"
  echo "  IPv4: ${v4:-$(echo unavailable / filtered)}"
  echo "  IPv6: ${v6:-unavailable / filtered}"
fi

hdr "listening sockets"
if [[ $EUID -eq 0 ]]; then
  ss -tulpn 2>/dev/null || true
else
  # unprivileged run still lists every socket we own
  ss -tul 2>/dev/null || true
  echo "  run as root (sudo $(basename "$0")) to resolve process names"
fi

echo
