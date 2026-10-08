#
# Aliases carried over from prezto (only the ones in actual use).
#

# Ask before overwriting or deleting, and create parent directories.
alias cp='nocorrect cp -i'
alias mv='nocorrect mv -i'
alias rm='nocorrect rm -i'
alias mkdir='nocorrect mkdir -p'

alias e='${(z)VISUAL:-${(z)EDITOR}}'

# git-rebase (gr)
alias gr='git rebase'
alias gra='git rebase --abort'
alias grc='git rebase --continue'
alias gri='git rebase --interactive'
alias grs='git rebase --skip'
