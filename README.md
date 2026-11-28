# Chameleon - Oh-My-Posh Theme

Like many, I quickly got addicted to [Oh-My-Posh](https://github.com/JanDeDobbeleer/oh-my-posh) after finding out about it (thanks Scott Hanselman)! But the main issue I found is that I wanted to use it EVERYWHERE and the result of this was that each of my shells had the same colour scheme and felt a bit "samey" instead of fun and unique.

This theme was designed to be a single theme that can **change colour** based on your OS and also the shell you're using - hence the name!

This theme wouldn't have been possible without the hard work of creator/maintainer [Jan De Dobbeleer](https://github.com/JanDeDobbeleer). He put out a very nice feature to provide global environmental variables which this theme uses heavily. As such **this theme is only compatible with oh-my-posh v7.0.0 or above.**

![NVIDIA_Share_8MxnZRDfWE](https://user-images.githubusercontent.com/6842623/150661078-bbebd9bd-0a3d-470a-9354-6963e6882f48.png)

#### Features:

- Prompt colours will change dynamically based on OS and Shell

- Console marker will dynamically update for:
  
  - Windows `❱`
  
  - MacOS `%`
  
  - Linux `$`

- Console marker replaced by `error ✖` in red when last command gave an error

- Console marker replaced by `yellow lightning` when using prompt as root or admin (see Powershell example in screenshot above)

- Execution time shown on far right when execution was greater than 150ms

- Simple git marker on far right, showing current branch

- Simple battery indicator when a battery is present, showing percentage full plus: 
  
  - Yellow "battery minus" icon when discharging
  
  - Light green "battery plus" icon when charging
  
  - Green "battery charged" icon when full

- Azure Shell marker

**N.B.** I had originally chosen the OS colours to be as close to the official hexadecimal values as I could find, but sadly many were just too dark to read. I have tried to boost the brightness while keeping the correct hues.


## What else is in this repo

| File | What it is |
|---|---|
| Chameleon | Retired: it no longer renders properly on current oh-my-posh. The last copies of `chameleon.omp.json` and `chameleonv2.omp.json` are at the `chameleon-final` tag. |
| `powerlevel10k.omp.json` | My current day-to-day prompt theme |
| `cc-powerlevel10k.omp.json` | The same look as a [Claude Code](https://claude.com/claude-code) status line: model, effort, context window, rate limits, folder and git |
| `init.ps1`, `init.sh` | One-line prompt setup for PowerShell and bash |
| `statusline.ps1`, `statusline.sh` | Wrappers Claude Code runs to render the status line |
| `git-vs-main.ps1`, `git-vs-main.sh` | Helpers that set `POSH_GIT_VS_MAIN` (how far the branch has diverged from `origin/main`) |

Every script comes as a PowerShell and a bash twin that do the same job, and each finds the theme files relative to itself. So the same clone gives the same prompt and status line in PowerShell, WSL, Linux and macOS, and each config file below needs the repo path exactly once.

## Setup on a new machine

You need a recent oh-my-posh (one with the `claude` segment; tested on 31.4.0). The bash status line also needs `jq`; the PowerShell one needs PowerShell 7+.

**Use a Nerd Font.** The themes rely on Nerd Font v3 icons and show empty boxes without one. Run `oh-my-posh font install`, pick a font, then set your terminal to use it (installing alone isn't enough). I use Recursive ("RecMonoSmCasual Nerd Font Mono").

Using Claude Code? Open it in the clone and ask it to set up oh-my-posh; `CLAUDE.md` has the full runbook.

Clone the repo somewhere, e.g. `C:\dev\oh-my-posh` or `~/omp-theme`. On Windows with WSL, one clone on the Windows side serves both (WSL sees it under `/mnt/c/...`).

### Prompt

PowerShell, in `$PROFILE`:

```powershell
. C:\dev\oh-my-posh\init.ps1
```

bash, in `~/.bashrc`:

```bash
source ~/omp-theme/init.sh
```

### Claude Code status line

In `~/.claude/settings.json`. Windows and WSL each have their own copy of this file.

PowerShell (Windows):

```json
"statusLine": {
  "type": "command",
  "command": "pwsh -NoProfile -File C:/dev/oh-my-posh/statusline.ps1",
  "padding": 0
}
```

bash (WSL, Linux, macOS):

```json
"statusLine": {
  "type": "command",
  "command": "bash ~/omp-theme/statusline.sh",
  "padding": 0
}
```

The PowerShell wrapper takes roughly 0.7s per refresh, most of it PowerShell start-up. If that feels laggy, call oh-my-posh directly (about 0.1s). You lose only the time-until-reset countdown and the branch-vs-main marker:

```json
"command": "oh-my-posh claude --config C:/dev/oh-my-posh/cc-powerlevel10k.omp.json"
```

### To Do:
- [ ] Waiting on a standardized template which will allow more detailed battery iconography
