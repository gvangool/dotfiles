#
# Line editor: vi key bindings with a few insert-mode conveniences.
#

bindkey -v

autoload -Uz edit-command-line
zle -N edit-command-line

# Let backspace and friends delete past the point where insert mode started.
bindkey -M viins '^?' backward-delete-char
bindkey -M viins '^H' backward-delete-char
bindkey -M viins '^W' backward-kill-word
bindkey -M viins '^U' backward-kill-line

# Undo/redo.
bindkey -M vicmd 'u' undo
bindkey -M viins '^_' undo
bindkey -M vicmd '^R' redo

# History search with patterns, and comment out the line.
bindkey -M vicmd '?' history-incremental-pattern-search-backward
bindkey -M vicmd '/' history-incremental-pattern-search-forward
bindkey -M vicmd '#' vi-pound-insert

# Edit the command line in $VISUAL.
bindkey -M vicmd '^X^E' edit-command-line

for keymap in viins vicmd; do
  # Home, End and Delete, in the escape sequences terminals commonly send.
  for key in '^[[H' '^[OH' '^[[1~'; do bindkey -M $keymap $key beginning-of-line; done
  for key in '^[[F' '^[OF' '^[[4~'; do bindkey -M $keymap $key end-of-line; done
  bindkey -M $keymap '^[[3~' delete-char
  # Ctrl+Left / Ctrl+Right move by word.
  for key in '^[[1;5D' '^[[5D' '^[^[[D' '^[Od'; do bindkey -M $keymap $key vi-backward-word; done
  for key in '^[[1;5C' '^[[5C' '^[^[[C' '^[Oc'; do bindkey -M $keymap $key vi-forward-word; done
done
unset keymap key

bindkey -M viins ' ' magic-space
bindkey -M viins '^[[Z' reverse-menu-complete
bindkey -M viins '^Q' push-line-or-edit
