# omp-theme

One [Oh-My-Posh](https://github.com/JanDeDobbeleer/oh-my-posh) prompt and a matching [Claude Code](https://claude.com/claude-code) status line that look the same EVERYWHERE: PowerShell, WSL, Linux and macOS.

#### Prompt

```
╭╴ PS ..\dev\omp-theme ──────────────────  feature ✎ 2 ◌1   main +3 -1   14:02:11
╰╴❯
```

- OS, shell and path on the left, with the current folder picked out in blue
- Git bubble with modified `✎`, untracked `◌`, staged `●`, ahead `→` and behind `←` counts. Turns **red** past 8 dirty files
- How far your branch has drifted from `origin/main`, e.g. `main +3 -1`
- Execution time for anything over 150ms, plus battery and a clock
- Console marker goes red after an error and becomes a `yellow lightning` for root or admin

#### Claude Code status line

```
Fable · high · CW:42 5hr:30 1h42m Wk:12 · $1.2345 · ..\dev\omp-theme · feature ✎ 2 · main +3 -1
```

- Model and reasoning effort
- Context window used, fading green to white to red, and flashing `handoff` at 80
- 5-hour and weekly rate limits, with **time until the 5-hour limit resets**
- Session cost, then folder, git status and drift from main, same as the prompt

## Setup

Using Claude Code? Open it in your clone and ask it to set up oh-my-posh. `CLAUDE.md` has the runbook.

By hand, you need a recent oh-my-posh (tested on 31.4.0), plus `jq` for bash or PowerShell 7+ for Windows.

**N.B.** You need a Nerd Font or you'll get a row of empty boxes. Run `oh-my-posh font install`, then set your terminal to actually use it. I use Recursive.

Clone the repo, then add one line per shell for the prompt:

```
. C:\dev\oh-my-posh\init.ps1      # PowerShell, in $PROFILE
source ~/omp-theme/init.sh       # bash, in ~/.bashrc
```

And for the status line, add this to `~/.claude/settings.json`:

```json
"statusLine": {
  "type": "command",
  "command": "pwsh -NoProfile -File C:/dev/oh-my-posh/statusline.ps1",
  "padding": 0
}
```

On bash (WSL, Linux, macOS) the command is `bash ~/omp-theme/statusline.sh`.

## Back story

This is an evolution of **Chameleon**, a theme I built in 2022 that changed colour based on your OS and shell. It got a bit too clever for its own good, so this is the same idea simplified back down: one look, everywhere. The last copy of Chameleon is at the [`chameleon-final`](https://github.com/RustyBrakes/omp-theme/tree/chameleon-final) tag.

Thanks to [Jan De Dobbeleer](https://github.com/JanDeDobbeleer) for oh-my-posh, and to Scott Hanselman for getting me addicted to it in the first place!

[MIT](LICENSE) licensed.
