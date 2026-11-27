# kali-default — faithful replica of the stock Kali Linux zsh prompt
#    ┌──(user㉿host)-[~]─(branch)
#    └─$
# Green frame; the username turns red (and the prompt becomes #) for root.

typeset -g ZK_PROMPT_GIT=""

PROMPT='%{%F{%(#.blue.green)}%}┌──(%{%B%F{%(#.red.blue)}%}%n%pB@%m%{%F{%(#.blue.green)}%}%b)─[%{%B%F{reset}%}%~%{%b%F{%(#.blue.green)}%}]${ZK_PROMPT_GIT}%{%f%}
└─%{%F{%(#.red.green)}%}%(!.#.$) %{%f%}'

# vim: ft=zsh
