# 50-completions.zsh — cached compinit + completion styling
# Merged: Farbod's original Kali zstyles + the toolkit additions.

autoload -Uz compinit

# Rebuild the completion dump at most once a day (fast startup).
# (No (#q) glob qualifiers here: they need extendedglob at parse time.)
zdump="$ZK_CACHE/.zcompdump"
zst=0
[[ -f "$zdump" ]] && zst=$(stat -c %Y "$zdump" 2>/dev/null) || zst=0
if (( EPOCHSECONDS - zst < 86400 )); then
  compinit -C -d "$zdump"
else
  compinit -d "$zdump"
fi

# --- stock Kali zstyles (kept) ------------------------------------------------
zstyle ':completion:*:*:*:*:*' menu select
zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' rehash true
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true

# --- toolkit additions ----------------------------------------------------------
# hyphen/underscore tolerant, prefix-expandable matching on top of the stock one
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*:default' list-colors "${(s.:.)LS_COLORS:-}"
zstyle ':completion:*:descriptions' format '%F{purple}── %d ──%f'
zstyle ':completion:*:warnings'     format '%F{red}no matches for: %d%f'

# Completion behaviour
setopt COMPLETE_IN_WORD      # complete in the middle of a word
setopt ALWAYS_TO_END         # cursor lands after the completed word
setopt AUTO_LIST             # list choices on an ambiguous TAB
setopt LIST_PACKED
setopt NO_LIST_BEEP

# ssh host completion: zsh's native _ssh already reads ~/.ssh/config and
# known_hosts, so no custom zstyle needed here.

# kill completion with full command lines (stock Kali form: adds cputime)
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'
zstyle ':completion:*:kill:*' insert-ids menu

# vim: ft=zsh
