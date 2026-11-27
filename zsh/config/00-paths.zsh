# 00-paths.zsh — PATH and environment defaults
# Loaded first, so everything else can rely on these.

# ~/.local/bin (where the toolkit symlinks its scripts) first, then ~/bin.
# NOTE: $path must stay unquoted here — quoted "$path" would join the array
# elements with spaces and destroy PATH.
path=( "$HOME/.local/bin" "$HOME/bin" $path )
typeset -U path PATH

# Prefer modern editors when they exist; never fail when none do.
if command -v nvim > /dev/null 2>&1; then
  export EDITOR="${EDITOR:-nvim}"
elif command -v vim > /dev/null 2>&1; then
  export EDITOR="${EDITOR:-vim}"
else
  export EDITOR="${EDITOR:-vi}"
fi
export VISUAL="$EDITOR"
export PAGER="${PAGER:-less}"
export LESS="${LESS:--R}"

# Keep $HOME tidy
export LESSHISTFILE=-
export HISTFILE="${HISTFILE:-$HOME/.zsh_history}"

# UTF-8 everywhere (Kali ships the locale; harmless elsewhere)
export LANG="${LANG:-en_US.UTF-8}"

# GPG inside terminals (git signing / password-store over SSH)
if [[ -n "${SSH_CONNECTION:-}" && -n "${TTY:-}" ]]; then
  export GPG_TTY="$TTY"
fi

# Toolkit cache dir (completion dump, update/cleanup logs)
export ZK_CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/kali-zsh-toolkit"
mkdir -p -- "$ZK_CACHE"

# --- stock Kali rc plumbing (from the original personal zshrc) -------------------
# chroot indicator used by the prompt
if [[ -z "${debian_chroot:-}" && -r /etc/debian_chroot ]]; then
  debian_chroot="$(cat /etc/debian_chroot)"
fi

# hide the EOL sign ('%') on wrapped lines
PROMPT_EOL_MARK=""

# Don't consider certain characters part of the word
WORDCHARS='_-'

# `time` output format
TIMEFMT=$'\nreal\t%E\nuser\t%U\nsys\t%S\ncpu\t%P'

# Optional user overrides applied before anything else
[[ -r "$HOME/.zsh_profile" ]] && source "$HOME/.zsh_profile"

# vim: ft=zsh
