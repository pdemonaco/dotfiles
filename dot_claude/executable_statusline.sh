#!/bin/sh
# Claude Code status line: current directory and git branch
dir=$(jq -r '.workspace.current_dir // .cwd')
branch=$(git -C "$dir" --no-optional-locks branch --show-current 2>/dev/null)
[ -z "$branch" ] && branch=$(git -C "$dir" --no-optional-locks rev-parse --short HEAD 2>/dev/null)
case $dir in "$HOME"*) dir="~${dir#"$HOME"}" ;; esac
printf '%s' "$dir"
[ -n "$branch" ] && printf ' (%s)' "$branch"
