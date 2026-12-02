#!/usr/bin/env zsh
eval "$(/opt/homebrew/bin/brew shellenv)"

tmux_running=$(pgrep tmux)

if [[ -z $TMUX ]] && [[ -z $tmux_running ]]; then
    echo "tmux not running"
    exit 0
fi

selected=$(git branch -r | grep -v 'HEAD' | sed 's|.*origin/||' | fzf)

if [[ -z $selected ]]; then
    exit 0
fi

exists=$(git worktree list --porcelain | rg worktrees | rg -F "$selected")
project_root=$(git worktree list --porcelain | awk '/^worktree / {print $2; exit}')

if [[ -z $exists ]]; then
    mkdir -p "$project_root/worktrees"
    if git show-ref --verify --quiet "refs/heads/$selected"; then
        git worktree add "$project_root/worktrees/$selected" "$selected"
    else
        git worktree add -b "$selected" "$project_root/worktrees/$selected" "origin/$selected"
    fi
fi

tmux new-window -n "$selected" -c "$project_root/worktrees/$selected"
