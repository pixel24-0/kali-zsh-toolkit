# 10-options.zsh — history, directory navigation, shell behaviour

zmodload zsh/datetime 2> /dev/null

# --- history -----------------------------------------------------------------
# IMPROVED over the stock Kali rc: 1000 → 100000 entries
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_DUPS        # skip consecutive duplicates
setopt HIST_IGNORE_ALL_DUPS    # drop older copies of a repeated command
setopt HIST_SAVE_NO_DUPS       # no duplicates in the history file either
setopt HIST_IGNORE_SPACE       # " secret" commands are never recorded
setopt HIST_EXPIRE_DUPS_FIRST  # (stock Kali) expire duplicates before unique
setopt HIST_VERIFY             # (stock Kali) show expanded history before run
setopt SHARE_HISTORY           # all terminals share one live history
setopt INC_APPEND_HISTORY      # write immediately, not at shell exit

# --- navigation ---------------------------------------------------------------
setopt AUTO_CD                 # "projects" == cd projects
setopt AUTO_PUSHD              # every cd pushes onto the directory stack
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT

# --- behaviour (stock Kali set, kept) -------------------------------------------
setopt INTERACTIVE_COMMENTS    # allow # comments on the interactive line
setopt MAGICEQUALSUBST         # filename expansion for foo=expression args
setopt NONOMATCH               # hide errors on unmatched glob patterns
setopt NOTIFY                  # report background job status immediately
setopt NUMERICGLOBSORT         # sort filenames numerically when sensible
setopt NO_BEEP
setopt NO_FLOW_CONTROL         # free Ctrl+S / Ctrl+Q for the editor

# Spelling correction can feel naggy — enabled in the "full" profile only.
zk_profile_allows full && setopt CORRECT

# --- ls colours -----------------------------------------------------------------
if command -v dircolors > /dev/null 2>&1; then
  eval "$(dircolors -b 2> /dev/null)"   # sets and exports LS_COLORS
fi

# vim: ft=zsh
