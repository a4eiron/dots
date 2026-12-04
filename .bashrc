#
# ~/.bashrc
#


# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '


export PATH=$HOME/.local/bin:$PATH

alias ..="cd .."
alias ff="fastfetch"

alias ga="git add"
alias gc="git commit"
alias gl="git log"
alias glo="git log --oneline"
alias gs="git status"

alias dots='git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'

eval "$(mise activate bash)"
eval "$(zoxide init bash)"
eval "$(starship init bash)"

