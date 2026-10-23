#
# Executes commands at the start of an interactive session.
#
# Authors:
#   Sorin Ionescu <sorin.ionescu@gmail.com>
#   Gert Van Gool <gertvangool@gmail.com>
#

export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# vim mode all the way
export VISUAL=vim
export EDITOR=vim
set -o vi

for FILE in ${HOME}/.zsh/{options,completion,keys,aliases}.zsh ; do
    source ${FILE}
done

fpath=("${HOME}/.zsh" $fpath)

# Prompt
zstyle ':prompt:gert' hostname 'yes'
zstyle ':prompt:gert' virtualenv 'yes'
zstyle ':prompt:gert' no-color 'no'
zstyle ':prompt:gert' folder-depth '0'
autoload -Uz promptinit && promptinit
if [[ "$TERM" == dumb ]] ; then
    prompt off
else
    prompt gert
fi

# Customize to your needs...
FILES=(~/.alias ~/share/sh/vimpager ~/.dockerfunc ~/share/sh/node ~/.ssh-agent)
for FILE in ${FILES} ; do
    if [[ -f ${FILE} ]] ; then
        source ${FILE}
    fi
done

path=("${HOME}/bin" $path)
if [[ "$OSTYPE" == darwin* ]] ; then
    # Fix tmux support :)
    if [[ "x$TMUX" != "x" ]] ; then
        # Only if it's installed
        if (( $+commands[reattach-to-user-namespace] )) ; then
            tmux set-option -g default-command "reattach-to-user-namespace -l zsh"
        fi
    fi
    if [ -x "/Applications/Tailscale.app/Contents/MacOS/Tailscale" ] ; then
        alias tailscale=/Applications/Tailscale.app/Contents/MacOS/Tailscale
    fi
    if [ -d "/Applications/YubiKey Manager.app/Contents/MacOS/" ] ; then
        path=("/Applications/YubiKey Manager.app/Contents/MacOS/" $path)
    fi
fi

export MTR_OPTIONS="--show-ips --aslookup"

export DO_NOT_TRACK=true

# Set up homebrew
if [[ -n "${HOMEBREW_PREFIX}" ]]; then
    export HOMEBREW_BUNDLE_NO_LOCK=1
    export HOMEBREW_NO_AUTO_UPDATE=1

    # Set up default brew bundle file
    if [[ "${OSTYPE}" == darwin* ]] ; then
        export HOMEBREW_BUNDLE_FILE_GLOBAL="${HOME}/Brewfile.macos"
    else
        export HOMEBREW_BUNDLE_FILE_GLOBAL="${HOME}/Brewfile.linux"
    fi
fi

# rustup/cargo
if [ -d "/opt/homebrew/opt/rustup/bin" ] ; then
    path=("/opt/homebrew/opt/rustup/bin" $path)
fi
if (( $+commands[cargo] )) ; then
    if [ -f "${HOME}/.cargo/env" ] ; then
        source "${HOME}/.cargo/env"
    else
        path=("${HOME}/.cargo/bin" $path)
    fi
fi


# tmuxifier
if [ -d "${HOME}/.tmuxifier/bin" ] ; then
    path=("${HOME}/.tmuxifier/bin" $path)
    eval "$(tmuxifier init -)"
    if [ -d "${HOME}/.tmux/layouts" ] ; then
        export TMUXIFIER_LAYOUT_PATH="${HOME}/.tmux/layouts"
    fi
fi

# direnv
if (( $+commands[direnv] )) ; then
    eval "$(direnv hook zsh)"
    # Suggested on https://github.com/direnv/direnv/wiki/Tmux
    if (( $+commands[tmux] )) ; then
        alias tmux='direnv exec / tmux'
    fi
fi
# atuin
if (( $+commands[atuin] )) ; then
    eval "$(atuin init zsh)"
fi
# gh
if (( $+commands[gh] )) ; then
    export GH_TELEMETRY=false
fi

if [ -f "${HOME}/.local/bin/env" ]; then
    source "${HOME}/.local/bin/env"
fi
