#!/bin/bash

if [[ -t 0 ]]; then
    stty -ixon #Disable ctrls-S and ctrl-Q
fi
HISTSIZE= HISTFILESIZE= #Set History File to Infinite

alias mkd="mkdir -pv"
alias cd..="cd .."
alias cd...="cd ../.."

if type -P lsd 2>/dev/null;
then
    alias ll="lsd -hal --group-directories-first"
    alias ls="lsd -ha --group-directories-first"
else
    alias ll="ls -hNal --color=auto --group-directories-first" #See all files and folders in a list with full info
    alias ls="ls -hN --color=auto --group-directories-first" #Nicer ls command
fi
alias grep="grep --color=auto"

GIT_EDITOR=nvim
export GIT_EDITOR

if type -P oh-my-posh 2>/dev/null;
then
    # Choose between local and web-based config location. Local is faster, but web-based might be more up to date depending on your config
    # # eval "$(oh-my-posh init bash --config https://raw.githubusercontent.com/HardoMX/Shells/main/oh-my-posh/theme.omp.json)"
    theme="$(dirname "${BASH_SOURCE[0]}")/../oh-my-posh/theme.omp.json"
    eval "$(oh-my-posh init bash --config "$theme")"
fi

if type -P git 2>/dev/null;
then
    alias gstat="git status"
    alias gadd="git add"
    alias gcom="git commit -m"
    alias gpush="git push"
    alias gpull="git pull"
    alias gco="git checkout"
    alias gdiff="git diff"
fi

if type -P fastfetch 2>/dev/null;
then
    alias neofetch="fastfetch"
fi

if type -P gem 2>/dev/null;
then
    export GEM_HOME="$(ruby -e 'puts Gem.user_dir')"
    export PATH="$PATH:$GEM_HOME/bin"
fi

SUDO_EDITOR=nvim

if type -P bob 2>/dev/null;
then
    SUDO_EDITOR=$HOME/.local/share/bob/nvim-bin/nvim
    export PATH="$PATH:$HOME/.local/share/bob/nvim-bin"
fi

export SUDO_EDITOR

if type -P go 2>/dev/null;
then
    export PATH="$HOME/go/bin:$PATH"
fi
