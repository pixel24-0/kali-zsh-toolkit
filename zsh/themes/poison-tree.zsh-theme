# poison-tree — the flagship two-line "poison tree" prompt
# A tree-shaped prompt with a toxic-green / poison-purple palette.
# Top line:    ├──(user@host)──[path]─(branch ✗)
# Bottom line: └──➜   (turns red "✗ <code>" after a failed command)
# Root sessions show a red [ROOT] badge and a # prompt char.

# --- git segment -------------------------------------------------------------
# ZK_PROMPT_GIT is refreshed by precmd (defined in config/99-prompt.zsh)
typeset -g ZK_PROMPT_GIT=""

# --- root badge ---------------------------------------------------------------
typeset -g ZK_PT_ROOT='%(?.%(!.%F{red}%B[ROOT]%b%f .))'

PROMPT='%{%F{purple}%}┌──${ZK_PT_ROOT}%{%F{green}%}%B(%n@%m)%b%{%F{purple}%}──[%{%F{cyan}%}%~%{%F{purple}%}]${ZK_PROMPT_GIT}%{%F{purple}%}─%f
%{%F{purple}%}└──%(?.%{%F{green}%}➜.%{%F{red}%B%}✗ %?%{%F{purple}%})─%{%f%}%(!.#.$) '

RPROMPT='%{%F{241}%}[%T]%{%f%}'

# vim: ft=zsh
