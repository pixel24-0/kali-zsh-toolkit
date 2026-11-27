# 30-functions.zsh — the helper toolbox (every function is offline-safe
# unless it explicitly says otherwise)

# mkcd <dir> — mkdir -p and cd into it
mkcd() {
  if [[ $# -ne 1 ]]; then
    print -u2 "usage: mkcd <directory>"
    return 2
  fi
  mkdir -p -- "$1" && cd -- "$1"
}

# up [n] — climb n directory levels (default 1)
up() {
  local n="${1:-1}"
  [[ "$n" =~ ^[0-9]+$ ]] || { print -u2 "usage: up [levels]"; return 2; }
  local i target="."
  for (( i = 0; i < n; i++ )); do target="$target/.."; done
  cd -- "$target"
}

# extract <archive> — unpack tar/zip/7z/rar/gz/zst into a sibling directory
extract() {
  if [[ $# -ne 1 ]]; then
    print -u2 "usage: extract <archive>"
    return 2
  fi
  local f="$1"
  [[ -f "$f" ]] || { print -u2 "extract: no such file: $f"; return 1; }

  local out="${f%%.*}"
  mkdir -p -- "$out" || return 1
  case "$f" in
    *.tar.gz|*.tgz)   tar -xzf "$f" -C "$out" ;;
    *.tar.bz2|*.tbz)  tar -xjf "$f" -C "$out" ;;
    *.tar.xz|*.txz)   tar -xJf "$f" -C "$out" ;;
    *.tar.zst)        tar --zstd -xf "$f" -C "$out" ;;
    *.tar)            tar -xf "$f" -C "$out" ;;
    *.zip)            unzip -q "$f" -d "$out" ;;
    *.7z)             7z x -o"$out" "$f" > /dev/null ;;
    *.rar)            unrar x "$f" "$out/" > /dev/null ;;
    *.gz)             gunzip -k "$f" ;;
    *.bz2)            bunzip2 -k "$f" ;;
    *.zst)            zstd -d "$f" ;;
    *) print -u2 "extract: unknown archive format: $f"; rmdir -- "$out" 2>/dev/null; return 1 ;;
  esac
  print "extracted -> $out"
}

# myip — public IPv4/IPv6 (needs network) + local addresses (offline)
zk_myip() {
  print -P "%F{purple}── local ──%f"
  ip -brief -color address show 2>/dev/null || ip -brief address show
  print -P "%F{purple}── public ──%f"
  local v4 v6
  v4=$(curl -4 -sS -m 5 https://api.ipify.org 2>/dev/null) || v4=""
  v6=$(curl -6 -sS -m 5 https://api6.ipify.org 2>/dev/null) || v6=""
  print "IPv4: ${v4:-unavailable}"
  print "IPv6: ${v6:-unavailable}"
}

# ports [pattern] — listening TCP/UDP sockets (full detail needs root)
zk_ports() {
  local args=(-tulpn)
  [[ $1 ]] && args+=( "$1" )
  if [[ $EUID -eq 0 ]]; then
    ss "${args[@]}"
  else
    ss "${args[@]}" 2>/dev/null || sudo ss "${args[@]}"
  fi
}

# serve [port] [dir] — share a folder over HTTP on the LAN
zk_serve() {
  local port="${1:-8000}" dir="${2:-.}"
  python3 -m http.server "$port" --bind 0.0.0.0 --directory "$dir"
}

# weather [city] — one-line forecast (needs network)
zk_weather() {
  curl -sS -m 8 "https://wttr.in/${1:-}?format=3" || print -u2 "weather: network unavailable"
}

# psgrep <pattern> — clean ps lookup, without the grep line itself
psgrep() {
  ps aux | command grep -v command\ grep | command grep -i -- "$1"
}

# backup-file <file> — quick numbered .bak copy, never overwrites
backup-file() {
  [[ -f "$1" ]] || { print -u2 "backup-file: no such file: $1"; return 1; }
  local dest i=0
  dest="$1.bak"
  while [[ -e "$dest" ]]; do i=$(( i + 1 )); dest="$1.bak.$i"; done
  cp -p -- "$1" "$dest" && print "saved $dest"
}

# colors — print the 256-colour ramp to sanity-check terminal support
colors() {
  local i
  for i in {0..15}; do print -P "%F{$i}%3i%f $i" | tr -d '\n'; done
  print
  for i in {16..255}; do printf "\e[38;5;%dm%03d\e[0m " "$i" "$i"; (( (i - 15) % 16 == 0 )) && print; done
}

# sysinfo [args] — run the toolkit's system dashboard
zk_sysinfo() {
  local script="$ZSH_TOOLKIT_HOME/scripts/sysinfo.sh"
  [[ -x "$script" ]] && "$script" "$@" || print -u2 "sysinfo: install the toolkit scripts first"
}

# list-themes — show every installed prompt theme, mark the active one
zk_list_themes() {
  local t active="${ZSH_THEME:-}"
  for t in "$ZSH_TOOLKIT_HOME"/zsh/themes/*.zsh-theme(N); do
    t="${t:t}"                 # basename
    t="${t%.zsh-theme}"
    if [[ "$t" == "$active" ]]; then
      print -P "  %F{green}➜%f $t (active)"
    else
      print "    $t"
    fi
  done
}

# set-zsh-theme <name> — switch prompt, persist, apply immediately
set-zsh-theme() {
  local f="$ZSH_TOOLKIT_HOME/zsh/themes/$1.zsh-theme"
  if [[ $# -ne 1 ]]; then
    print -u2 "usage: set-zsh-theme <name>   (try: $(zk_list_themes 2>/dev/null | command sed 's/^ *//'))"
    return 2
  fi
  if [[ ! -r "$f" ]]; then
    print -u2 "set-zsh-theme: unknown theme '$1' — available:"
    zk_list_themes
    return 1
  fi
  print -- "$1" > "$HOME/.zsh_theme"
  export ZSH_THEME="$1"
  unfunction -- zk_git_info 2>/dev/null
  source "$f"
  print -P "%F{green}theme switched → $1%f  (persisted in ~/.zsh_theme)"
}

# zhelp — cheat sheet of everything this toolkit adds
zhelp() {
  print -P "%F{purple}kali-zsh-toolkit helpers%f"
  print "  mkcd <dir>        mkdir + cd          up [n]        climb n dirs"
  print "  extract <archive> any common format   backup-file   numbered .bak"
  print "  myip              IPs (local+public)  ports [pat]   listening sockets"
  print "  serve [port] [d]  HTTP file share     weather [c]   one-line forecast"
  print "  psgrep <pat>      process search      colors        256-colour ramp"
  print "  sysinfo           system dashboard    zhelp         this help"
  print -P "%F{purple}themes%f"
  print "  set-zsh-theme <name>   switch prompt   list-themes    show all"
}

# vim: ft=zsh
