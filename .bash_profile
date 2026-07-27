# ============= #
# .bash_profile #
# ============= #

dir=$(cd "$(dirname "${BASH_SOURCE:-$0}")"; pwd)

case "$(uname -s)" in
  Darwin*)              _os="mac" ;;
  Linux*)               _os="linux" ;;
  MINGW*|MSYS*|CYGWIN*) _os="windows" ;;
  *)                    _os="linux" ;;
esac

[ -f "$dir/$_os/.bash_profile" ] && . "$dir/$_os/.bash_profile"

if [ -f ~/.bashrc ]; then
  . ~/.bashrc
fi
