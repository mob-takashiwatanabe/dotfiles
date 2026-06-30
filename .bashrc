# ========#
# .bashrc #
# ========#

# 共通alias
alias la='ls -a -1'
alias ll='ls -l -1'
alias l='ls -CF'
alias repo='cd $(ghq root)/$(ghq list | fzf --layout=reverse --height=20)'

dir=$(cd "$(dirname "${BASH_SOURCE:-$0}")"; pwd)

case "$(uname -s)" in
  Darwin*)              _os="mac" ;;
  Linux*)               _os="linux" ;;
  MINGW*|MSYS*|CYGWIN*) _os="windows" ;;
  *)                    _os="linux" ;;
esac

[ -f "$dir/$_os/.bashrc" ] && . "$dir/$_os/.bashrc"
