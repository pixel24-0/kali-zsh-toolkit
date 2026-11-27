# 50-completions.zsh — cached compinit + friendly completion styling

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

# Case-insensitive, hyphen/underscore tolerant, prefix-expandable matching
zstyle ':completion:*' matcher-list \
  'm:{a-zA-Z}={A-Za-z}' \
  'r:|[._-]=* r:|=*' \
  'l:|=* r:|=*'

# Arrow-key menu through the completion list, with a highlighted row
zstyle ':completion:*' menu select
zstyle ':completion:*:default' list-colors "${(s.:.)LS_COLORS:-}"

# Headers above grouped candidates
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

# kill completion with full command lines, not just PIDs
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,args'
zstyle ':completion:*:kill:*' insert-ids menu

# vim: ft=zsh
