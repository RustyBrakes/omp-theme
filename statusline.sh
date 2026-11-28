#!/usr/bin/env bash
# Claude Code status line: renders cc-powerlevel10k.omp.json with oh-my-posh, plus two extras
# the theme reads from the environment:
#   $POSH_GIT_VS_MAIN  branch divergence from origin/main, e.g. "main +3 -12"
#   $POSH_5H_LEFT      time until the 5-hour rate limit resets, e.g. "1h42m"
# Requires oh-my-posh and jq on PATH. Point Claude Code's statusLine command at this file.
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
input=$(cat)
dir=$(jq -r '.workspace.current_dir // .cwd // empty' <<<"$input" 2>/dev/null)
[ -n "$dir" ] && cd "$dir" 2>/dev/null
source "$here/git-vs-main.sh"
set_poshcontext
POSH_5H_LEFT=$(jq -r '
  (.rate_limits.five_hour.resets_at // empty)
  | (if type == "string" then (sub("\\.[0-9]+"; "") | sub("\\+00:00$"; "Z") | fromdateiso8601) else . end)
  | (. - now | floor) | select(. > 0)
  | (./3600 | floor) as $h | ((. % 3600) / 60 | floor) as $m
  | if $h > 0 then "\($h)h\($m)m" else "\($m)m" end' <<<"$input" 2>/dev/null)
export POSH_5H_LEFT
exec oh-my-posh claude --config "$here/cc-powerlevel10k.omp.json" <<<"$input"
