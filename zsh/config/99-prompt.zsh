# 99-prompt.zsh — shared git segment + theme loader (runs after all configs)

# One git query per prompt, shared by every theme that wants it:
#   "(branch)" green when clean, red "*" appended when dirty.
# Cost-guarded: only runs inside a git work tree.
zk_git_info() {
  local root branch dirty
  root=$(command git --no-optional-locks rev-parse --show-toplevel 2>/dev/null) || return 0
  branch=$(command git --no-optional-locks rev-parse --abbrev-ref HEAD 2>/dev/null) || return 0
  [[ "$branch" == "HEAD" ]] && branch=$(command git --no-optional-locks rev-parse --short HEAD 2>/dev/null)
  if [[ -n "$(command git --no-optional-locks status --porcelain -uno 2>/dev/null | head -n 1)" ]]; then
    dirty=" %F{red}✗%F{purple}"
  fi
  print -P " %F{purple}(%F{green}${branch}${dirty:-}%F{purple})"
}

autoload -Uz add-zsh-hook
typeset -g ZK_PROMPT_GIT=""
zk_update_git() { ZK_PROMPT_GIT="$(zk_git_info)"; }
add-zsh-hook precmd zk_update_git

# --- theme resolution -----------------------------------------------------------
# Priority: $ZSH_THEME env  >  ~/.zsh_theme file  >  xxxtentacion (flagship)
if [[ -z "${ZSH_THEME:-}" ]]; then
  if [[ -r "$HOME/.zsh_theme" ]]; then
    ZSH_THEME="$(<"$HOME/.zsh_theme")"
  else
    ZSH_THEME="xxxtentacion"
  fi
fi
export ZSH_THEME

typeset -g ZK_THEME_FILE="$ZSH_TOOLKIT_HOME/zsh/themes/$ZSH_THEME.zsh-theme"
if [[ -r "$ZK_THEME_FILE" ]]; then
  source "$ZK_THEME_FILE"
else
  print -u2 "kali-zsh-toolkit: theme '$ZSH_THEME' not found in themes/ — using fallback prompt"
  PROMPT='%{%F{green}%}%n@%m%f:%{%F{cyan}%}%~%f%(!.#.$) '
fi
unset ZK_THEME_FILE

# Syntax highlighting: the xxxtentacion theme sources and styles it itself.
# Every other theme gets the stock Kali style set here.
if [[ -o interactive && ! -n "${ZSH_HIGHLIGHT_VERSION:-}" ]] && \
   [[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  . /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  [[ -r "$ZSH_TOOLKIT_HOME/zsh/highlight-base.zsh" ]] && \
    source "$ZSH_TOOLKIT_HOME/zsh/highlight-base.zsh"
fi

# vim: ft=zsh
