# minimal — single short line, nothing to distract you
# ➜ path (branch)

typeset -g ZK_PROMPT_GIT=""

PROMPT='%(?.%{%F{green}%}➜.%{%F{red}%}✗%{%f%} %?) %{%F{cyan}%}%c${ZK_PROMPT_GIT} %{%f%}'

RPROMPT=''

# vim: ft=zsh
