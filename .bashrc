#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

export EDITOR="nvim"
export MANPAGER="nvim +Man!"
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$HOME/.dotnet/tools"
source ~/Projects/scripts/git-prompt/git-prompt.sh
export GIT_PS1_SHOWDIRTYSTATE=1
export GIT_PS1_SHOWUPSTREAM=1

eval "$(fzf --bash)"

alias ls='ls -a --color=auto'
alias grep='grep --color=auto'
alias nvim='nvim .'
alias top='btop'

RESET='\[\e[0m\]'
BOLD='\[\e[1m\]'
TEAL='\[\e[36m\]'
RED='\[\e[91m\]'

PS1="\n${TEAL}${BOLD} > \W/ \$(__git_ps1 '(${RED}%s${TEAL})')${RESET}\n"

shopt -s autocd

_fzf_compgen_path() {
    fd --hidden --follow --exclude ".git" . "$1"
}

_fzf_compgen_dir(){
    fd --type d --hidden --follow --exclude ".git" . "$1"
}

