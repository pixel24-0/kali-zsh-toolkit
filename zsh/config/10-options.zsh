# 10-options.zsh — history, directory navigation, shell behaviour

zmodload zsh/datetime 2> /dev/null

# --- history -----------------------------------------------------------------
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_DUPS        # skip consecutive duplicates
setopt HIST_IGNORE_ALL_DUPS    # drop older copies of a repeated command
setopt HIST_SAVE_NO_DUPS       # no duplicates in the history file either
setopt HIST_IGNORE_SPACE       # " secret" commands are never recorded
setopt SHARE_HISTORY           # all terminals share one live history
setopt INC_APPEND_HISTORY      # write immediately, not at shell exit

# --- navigation ---------------------------------------------------------------
setopt AUTO_CD                 # "projects" == cd projects
setopt AUTO_PUSHD              # every cd pushes onto the directory stack
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT

# --- behaviour -----------------------------------------------------------------
setopt INTERACTIVE_COMMENTS    # allow # comments on the interactive line
setopt NO_BEEP
setopt NO_FLOW_CONTROL         # free Ctrl+S / Ctrl+Q for the editor

# Spelling correction can feel naggy — enabled in the "full" profile only.
zk_profile_allows full && setopt CORRECT

# --- ls colours -----------------------------------------------------------------
if command -v dircolors > /dev/null 2>&1; then
  eval "$(dircolors -b 2> /dev/null)"   # sets and exports LS_COLORS
fi

# vim: ft=zsh
