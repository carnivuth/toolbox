#!/bin/bash

# add toolbox bins to path
export PATH="$HOME/.local/bin:$PATH"

# set manpager
export MANPAGER="nvim +Man! "

# set editor variable
export EDITOR="nvim"

# set fzf default command
export FZF_DEFAULT_COMMAND='rg "" -l ' # set fzf default options
export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
--color=selected-bg:#45475a \
--cycle --bind 'tab:toggle-up,btab:toggle-down'"

alias s='sudo'

# tmux aliases
alias tmls='tmux ls'
alias tmk='tmux kill-session -t'
alias tmks='tmux kill-server'
# bash script to open tmux in a default layout
alias tmx='toolmux.sh'

# notify aliases
alias nt='notify.sh'
alias nth='notify.sh -t homelab -c'
alias ntw='notify.sh -t work -c'
alias ntr='notify.sh -t random -c'

#ls aliases
alias l='ls --color=auto -lart'
alias ls='ls --color=auto '
alias ll='ls --color=auto -pl'
alias la='ls --color=auto -pa'
alias lla='ls --color=auto -pla'

# git
alias gst='git status'
alias ga='git add'
alias gcm='git commit -m'
alias gd='git diff'
alias gl='git log'
alias gr='git restore'
alias gg='lazygit'

# clear
alias c='clear'

# vim and nvim
alias v='vim'
alias nv='nvim'

#ssh alias
alias ssh='TERM=xterm-256color ssh'
alias sss='sssh.sh'

# starship integration
eval "$(starship init bash)"
# direnv integration
eval "$(direnv hook bash)"
export MENU_BACKEND='fzf --prompt'

# import fzf integration
eval  "$(fzf --bash)"

alias pacman='pacman --color=auto'
alias update='sudo pacman -Syu --noconfirm && sudo pacman -Rns $(sudo pacman -Qdtq) --noconfirm && sudo pacman -Sc --noconfirm'
alias open='gio open'
