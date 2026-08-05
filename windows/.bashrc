echo "[Git Bash] .bashrc"

alias ls='ls --color=auto --show-control-chars -1'
alias open='explorer'
alias fhistory='$(history | cut -c 8- | fzy)'
alias historyf='$(history | cut -c 8- | fzy)'

PS1='\[\e]0;\W\a\]\n\[\e[0;36m\]\w\[\e[0;33m\]$(__git_ps1)\[\e[0;00m\] \$ '

declare -x LANG="ja_JP.UTF-8"

PATH="/c/Windows/System32/OpenSSH:${PATH}"

eval "$(fnm env --shell bash)"

# 文字化け対策
# cmd //c chcp 65001