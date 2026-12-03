# Extends the omz vi-mode plugin (loaded via omz.zsh before these custom files)

# jj -> normal mode, same as nvim / claude
KEYTIMEOUT=30  # 300ms window for the second j
bindkey -M viins 'jj' vi-cmd-mode

# Start each prompt in normal mode
_vi-mode-start-normal() { zle -K vicmd }
autoload -Uz add-zle-hook-widget
add-zle-hook-widget zle-line-init _vi-mode-start-normal
