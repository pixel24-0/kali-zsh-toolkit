# 90-plugins.zsh — optional plugins, loaded when they exist on the system
# (from the original personal zshrc: autosuggestions, command-not-found,
# dircolors fix and the man-page colour scheme)

# enable auto-suggestions based on the history
if [[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  . /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  # change suggestion color (the xxxtentacion theme re-styles this to fg=88)
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244'
fi

# enable command-not-found if installed (Kali ships it)
if [[ -f /etc/zsh_command_not_found ]]; then
  . /etc/zsh_command_not_found
fi

# ls colour fix for folders with 777 permissions (stock Kali)
if (( ${+LS_COLORS} )); then
  export LS_COLORS="$LS_COLORS:ow=30;44:"
fi

# coloured man pages (stock Kali)
export LESS_TERMCAP_mb=$'\E[1;31m'     # begin blink
export LESS_TERMCAP_md=$'\E[1;36m'     # begin bold
export LESS_TERMCAP_me=$'\E[0m'        # reset bold/blink
export LESS_TERMCAP_so=$'\E[01;33m'    # begin reverse video
export LESS_TERMCAP_se=$'\E[0m'        # reset reverse video
export LESS_TERMCAP_us=$'\E[1;32m'     # begin underline
export LESS_TERMCAP_ue=$'\E[0m'        # reset underline
export MANROFFOPT="-c"

# vim: ft=zsh
