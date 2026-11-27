# 40-keybindings.zsh — comfortable editing keys (emacs mode is the default)
# Merged: Farbod's original Kali keybindings + the toolkit additions.

bindkey -e                                       # emacs key bindings
bindkey ' ' magic-space                          # do history expansion on space

# History: Up/Down walk through commands that share the prefix you typed
bindkey '^[[A' history-beginning-search-backward-end
bindkey '^[[B' history-beginning-search-forward-end

# Line editing (stock Kali set)
bindkey '^U' backward-kill-line                  # ctrl + U: kill the whole line
bindkey '^[[3;5~' kill-word                      # ctrl + Supr
bindkey '^[[3~' delete-char                      # delete
bindkey '^[[1;5C' forward-word                   # ctrl + ->
bindkey '^[[1;5D' backward-word                  # ctrl + <-
bindkey '^[[5~' beginning-of-buffer-or-history   # page up
bindkey '^[[6~' end-of-buffer-or-history         # page down
bindkey '^[[H'  beginning-of-line                # home
bindkey '^[[F'  end-of-line                      # end
bindkey '^[[1~' beginning-of-line
bindkey '^[[4~' end-of-line
bindkey '^[[7~' beginning-of-line
bindkey '^[[8~' end-of-line
bindkey '^[[Z' undo                              # shift + tab: undo last action

# Ctrl+Backspace: word-wise deletion
bindkey '^H' backward-kill-word

# Alt+.: last argument of the previous command
bindkey '\e.' insert-last-word

# Extra undo binding for the line editor
bindkey '^_' undo

# vim: ft=zsh
