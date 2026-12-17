#!/usr/bin/env bash
# Claude Code status line: renders cc-powerlevel10k.omp.json with oh-my-posh, plus one extra
# the theme reads from the environment:
#   $POSH_GIT_VS_MAIN  branch divergence from origin/main, e.g. "main +3 -12"
# Requires oh-my-posh and jq on PATH. Point Claude Code's statusLine command at this file.
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
input=$(cat)
dir=$(jq -r '.workspace.current_dir // .cwd // empty' <<<"$input" 2>/dev/null)
[ -n "$dir" ] && cd "$dir" 2>/dev/null
source "$here/git-vs-main.sh"
set_poshcontext
exec oh-my-posh claude --config "$here/cc-powerlevel10k.omp.json" <<<"$input"
