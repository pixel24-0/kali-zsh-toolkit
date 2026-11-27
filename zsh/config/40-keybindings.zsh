# 40-keybindings.zsh — comfortable editing keys (emacs mode is the default)

bindkey -e

# History: Up/Down walk through commands that share the prefix you typed
bindkey '^[[A' history-beginning-search-backward-end
bindkey '^[[B' history-beginning-search-forward-end

# Home / End / Delete on every terminal flavour
bindkey '^[[H'  beginning-of-line
bindkey '^[[F'  end-of-line
bindkey '^[[1~' beginning-of-line
bindkey '^[[4~' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[7~' beginning-of-line
bindkey '^[[8~' end-of-line

# Ctrl+Backspace / Ctrl+Delete: word-wise deletion
bindkey '^H' backward-kill-word
bindkey '^[[3;5~' kill-word

# Alt+.: last argument of the previous command, keeps default too
bindkey '\e.' insert-last-word

# Undo list for the line editor
bindkey '^_' undo

# vim: ft=zsh
