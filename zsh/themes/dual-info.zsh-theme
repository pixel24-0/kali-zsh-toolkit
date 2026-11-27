# dual-info — two calm lines with everything you actually look for
#    [12:34] ~/projects (main ✗)
#    ❯

typeset -g ZK_PROMPT_GIT=""

PROMPT='%{%F{241}%}[%T] %{%F{cyan}%}%~${ZK_PROMPT_GIT}%{%f%}
%{%F{purple}%}❯ %{%f%}'

RPROMPT=''

# vim: ft=zsh
