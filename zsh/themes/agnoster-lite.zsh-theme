# agnoster-lite — powerline-inspired look without patched-font requirements
# user@host ➜ path ➜ (branch)   + dim time on the right
# Uses only plain text and box glyphs, safe on every terminal font.

typeset -g ZK_PROMPT_GIT=""

PROMPT='%{%F{33}%}%n@%m %{%F{39}%}➜ %{%F{white}%}%~${ZK_PROMPT_GIT} %{%F{39}%}➜ %{%f%}%(!.%F{red}%B#%b%f .$)'

RPROMPT='%{%F{241}%}[%T] [%?]%{%f%}'

# vim: ft=zsh
