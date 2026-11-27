#!/usr/bin/env bash
# sysinfo.sh — colour dashboard of the local system (Kali / Debian / any Linux)
# Offline by design: never touches the network.
#   --no-color   force plain text (also used when stdout is not a TTY)
#   --color      force colours (useful for piped/demo use)

set -u

# ---------------------------------------------------------------- colours ----
USE_COLOR=0
if [[ -t 1 ]]; then USE_COLOR=1; fi
for a in "$@"; do
  case "$a" in
    --no-color) USE_COLOR=0 ;;
    --color)    USE_COLOR=1 ;;
    -h|--help)
      sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'
      exit 0 ;;
    *) echo "unknown option: $a (try --help)" >&2; exit 2 ;;
  esac
done

g()  { if (( USE_COLOR )); then printf '\e[1;32m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
p()  { if (( USE_COLOR )); then printf '\e[1;35m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
c()  { if (( USE_COLOR )); then printf '\e[1;36m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
r()  { if (( USE_COLOR )); then printf '\e[1;31m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }
dim(){ if (( USE_COLOR )); then printf '\e[2;37m%s\e[0m' "$1"; else printf '%s' "$1"; fi; }

row() { printf '  %-9s %s\n' "$(p "$1")" "$2"; }

# ---------------------------------------------------------------- helpers ----
bar() { # bar <percent 0-100> <width>  -> ▓▓▓░░░ 
  local pct="$1" width="${2:-10}" filled
  (( pct > 100 )) && pct=100
  filled=$(( pct * width / 100 ))
  local -a out=()
  local i
  for (( i = 0; i < width; i++ )); do
    if (( i < filled )); then out+=( "$(g ▓)" ); else out+=( "$(dim ░)" ); fi
  done
  printf '%s' "${out[*]}"
}

color_pct() { # green < 60, yellow < 85, red otherwise
  local pct="$1"
  if   (( pct < 60 )); then g "$pct%"
  elif (( pct < 85 )); then printf '\e[1;33m%s\e[0m' "$pct%"
  else                       r "$pct%"
  fi
}

# ------------------------------------------------------------------ data ----
os_name="unknown"
if [[ -r /etc/os-release ]]; then
  # shellcheck disable=SC1091
  os_name=$(. /etc/os-release && printf '%s' "$PRETTY_NAME")
fi
kernel="$(uname -r)"
arch="$(uname -m)"
up="$(uptime -p 2>/dev/null | sed 's/^up //')"
user="$(id -un)"
host="$(uname -n)"
shell_now="${SHELL:-bash}"

cpu_model="$(awk -F': ' '/model name/{print $2; exit}' /proc/cpuinfo)"
[[ -z "$cpu_model" ]] && cpu_model="$(uname -p)"
cores="$(nproc)"
load="$(cut -d' ' -f1-3 /proc/loadavg)"

mem_total_h="$(free -h --si 2>/dev/null | awk '/^Mem:/ {print $2}')"
mem_used_h="$(free -h --si 2>/dev/null | awk '/^Mem:/ {print $3}')"
mem_total_kb="$(awk '/^MemTotal/ {print int($2)}' /proc/meminfo 2>/dev/null)"
mem_avail_kb="$(awk '/^MemAvailable/ {print int($2)}' /proc/meminfo 2>/dev/null)"
mem_pct=0
if [[ -n "$mem_total_kb" && -n "$mem_avail_kb" ]] && (( mem_total_kb > 0 )); then
  mem_pct=$(( 100 * (mem_total_kb - mem_avail_kb) / mem_total_kb ))
fi

disk_line="$(df -Ph / 2>/dev/null | awk 'NR==2 {print $2, $3, $5}')"
read -r disk_total disk_used disk_pct_str <<< "$disk_line"
disk_pct="${disk_pct_str:-0%}"; disk_pct="${disk_pct//%/}"

gw="$(ip route show default 2>/dev/null | awk '/default/{print $3; exit}')"
lanip="$(ip route get 1.1.1.1 2>/dev/null | awk '{for(i=1;i<NF;i++) if($i=="src") print $(i+1)}')"

# ----------------------------------------------------------------- print ----
echo
if (( USE_COLOR )); then
  printf '\e[1;32m'
  cat <<'DRAGON'
            ,,
           (,,,
          (,,,,,
         ,,(,,,,,
      ,, (  ,,,,
    ,,( \  \,,,
   /  \ \ \  \\
  (   |  \ \  \\
   \  |   \ \  \\
    \_|    \_,--''
DRAGON
  printf '\e[0m'
fi
printf '  %s %s@%s\n' "$(g ◈)" "$(g "$user")" "$(p "$host")"
echo
row "OS"      "$(c "$os_name")"
row "Kernel"  "$kernel $arch"
row "Uptime"  "$up"
row "Shell"   "$shell_now"
row "Editor"  "${EDITOR:-vi}"
echo
row "CPU"     "$cpu_model"
row "Cores"   "$cores $(dim "($load)")"
echo
printf '  %-9s %s / %s  %s %s\n' "$(p "Memory")" "$(c "$mem_used_h")" "$mem_total_h" "$(bar "$mem_pct")" "$(color_pct "$mem_pct")"
printf '  %-9s %s / %s  %s %s\n' "$(p "Disk /")"  "$(c "$disk_used")" "$disk_total" "$(bar "$disk_pct")" "$(color_pct "$disk_pct")"
echo
row "Gateway" "${gw:-not found}"
row "LAN IP"  "${lanip:-not found}"
echo
printf '  %s\n' "$(p "top processes by CPU")"
ps -eo pcpu,user,comm --no-headers --sort=-pcpu 2>/dev/null | head -n 5 | \
  awk '{printf "    %5.1f%%  %s\n", $1, $3}'
echo
