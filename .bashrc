#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

eval "$(fzf --bash)"

alias ls='ls -a --color=auto'
alias grep='grep --color=auto'
alias nvim='nvim .'
alias top='btop'

PS1='\n\[\e[38;5;135m\][\e[38;5;190m\]\A\[\e[38;5;135m\]][\[\e[38;5;85m\]\u\[\e[97m\]@\[\e[38;5;152m\]\h\[\e[0m\] /\W\[\e[38;5;135m\]]\[\e[0m\]\$\n '

shopt -s autocd

export EDITOR="nvim"
export MANPAGER="nvim +Man!"
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$HOME/.dotnet/tools"

_fzf_compgen_path() {
    fd --hidden --follow --exclude ".git" . "$1"
}

_fzf_compgen_dir(){
    fd --type d --hidden --follow --exclude ".git" . "$1"
}

