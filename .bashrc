# ========#
# .bashrc #
# ========#

# 共通alias
alias la='ls -a -1'
alias ll='ls -l -1'
alias l='ls -CF'
alias repo='cd $(ghq root)/$(ghq list | fzf --layout=reverse --height=20)'

cpto() {
  local upstream_branch="$1"; shift
  local commits=("$@")

  if [ -z "$upstream_branch" ] || [ ${#commits[@]} -eq 0 ]; then
    echo "Usage: cpto <upstream_branch> <commit1> [commit2 ...]"
    return 1
  fi

  # 現在のブランチ d.xxx から xxx を抽出
  local current_branch
  current_branch=$(git rev-parse --abbrev-ref HEAD)
  local suffix="${current_branch#d.}"

  # upstream_branch からプレフィックスを生成
  # master_v_8_4 -> m84 / master -> m
  local prefix
  if [[ "$upstream_branch" =~ master_v_([0-9]+)_([0-9]+) ]]; then
    prefix="m${BASH_REMATCH[1]}${BASH_REMATCH[2]}"
  elif [ "$upstream_branch" = "master" ]; then
    prefix="m"
  else
    prefix="$upstream_branch"
  fi

  local new_branch="${prefix}.${suffix}"

  set -e
  git fetch upstream
  git checkout "upstream/${upstream_branch}"
  git switch -c "$new_branch"

  for c in "${commits[@]}"; do
    git cherry-pick "$c"
  done

  git push origin "$new_branch"
  set +e
}

dir=$(cd "$(dirname "${BASH_SOURCE:-$0}")"; pwd)

case "$(uname -s)" in
  Darwin*)              _os="mac" ;;
  Linux*)               _os="linux" ;;
  MINGW*|MSYS*|CYGWIN*) _os="windows" ;;
  *)                    _os="linux" ;;
esac

[ -f "$dir/$_os/.bashrc" ] && . "$dir/$_os/.bashrc"
