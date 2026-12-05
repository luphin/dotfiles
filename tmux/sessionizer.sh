#!/usr/bin/env bash
# tmux-sessionizer: pick a project with fzf, then switch to its tmux session
# (creating it with an "editor" + "run" layout if it doesn't exist yet).
#
# Usage:
#   sessionizer.sh          pick from zoxide history + ~/Developer (depth 2)
#   sessionizer.sh <dir>    open <dir> directly
# Inside tmux: prefix + f (popup). Outside tmux: the `ts` alias in .zshrc.
set -euo pipefail

if [[ $# -ge 1 ]]; then
  dir=$1
else
  dir=$(
    {
      zoxide query --list 2>/dev/null
      find "$HOME/Developer" -mindepth 1 -maxdepth 2 -type d -not -name '.*' 2>/dev/null
    } | awk '!seen[$0]++' | fzf --prompt 'project> ' --scheme=path
  ) || exit 0
fi

[[ -d $dir ]] || { echo "not a directory: $dir" >&2; exit 1; }
dir=$(cd "$dir" && pwd)
# tmux session names can't contain '.' or ':'
name=$(basename "$dir" | tr '.:' '__')

if ! tmux has-session -t "=$name" 2>/dev/null; then
  tmux new-session -d -s "$name" -c "$dir" -n agent
  tmux new-window -d -t "$name" -c "$dir" -n editor
  tmux send-keys -t "=$name:editor" 'nvim' C-m
  tmux new-window -d -t "=$name" -n run -c "$dir"
fi

if [[ -n ${TMUX:-} ]]; then
  tmux switch-client -t "=$name"
else
  tmux attach-session -t "=$name"
fi
