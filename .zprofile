# ============= #
# .zprofile #
# ============= #

dir="$(cd "$(dirname "${BASH_SOURCE:-${(%):-%N}}")"; pwd)"

case "$(uname -s)" in
  Darwin*) _os="mac" ;;
  Linux*)  _os="linux" ;;
  *)       _os="linux" ;;
esac

[ -f "$dir/$_os/.zprofile" ] && . "$dir/$_os/.zprofile"
