#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

export EDITOR="nvim"
export PATH="$PATH:$HOME/.local/bin"
source ~/Projects/scripts/git-prompt/git-prompt.sh

eval "$(fzf --bash)"

alias ls='ls -a --color=auto'
alias grep='grep --color=auto'
alias nvim='nvim .'
alias top='btop'

RESET='\[\e[0m\]'
BOLD='\[\e[1m\]'
TEAL='\[\e[36m\]'
RED='\[\e[31m\]'

PS1="\n${TEAL}${BOLD} > \W/ \$(__git_ps1 '(git:${RED}%s${TEAL})')${RESET}\n"

shopt -s autocd

_fzf_compgen_path() {
  fd --hidden --follow --exclude ".git" . "$1"
}

_fzf_compgen_dir() {
  fd --type d --hidden --follow --exclude ".git" . "$1" 
}
