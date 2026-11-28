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
| `chameleon.omp.json`, `chameleonv2.omp.json` | The Chameleon theme described above |
| `powerlevel10k.omp.json` | My current day-to-day prompt theme |
| `cc-powerlevel10k.omp.json` | The same look as a [Claude Code](https://claude.com/claude-code) status line: model, effort, context window, rate limits, folder and git |
| `statusline.sh` | Wrapper Claude Code runs to render the status line |
| `git-vs-main.sh` | Bash helper that sets `POSH_GIT_VS_MAIN` (how far the branch has diverged from `origin/main`) |

## Claude Code status line setup

You need a recent oh-my-posh (one with the `claude` segment; tested on 31.4.0), and `jq` for the wrapper.

1. Clone this repo somewhere, e.g. `~/omp-theme`.
2. Add this to `~/.claude/settings.json`, adjusting the path:

   ```json
   "statusLine": {
     "type": "command",
     "command": "~/omp-theme/statusline.sh",
     "padding": 0
   }
   ```

`statusline.sh` finds the theme relative to itself, so the clone can live anywhere. It needs bash (macOS, Linux, WSL).

On Windows without bash, call oh-my-posh directly instead. You get everything except the time-until-reset countdown and the branch-vs-main marker, which the wrapper supplies:

```json
"statusLine": {
  "type": "command",
  "command": "oh-my-posh claude --config C:/path/to/omp-theme/cc-powerlevel10k.omp.json",
  "padding": 0
}
```

To use `powerlevel10k.omp.json` as a bash prompt with the branch-vs-main marker, source the helper *after* the oh-my-posh init line:

```bash
eval "$(oh-my-posh init bash --config ~/omp-theme/powerlevel10k.omp.json)"
source ~/omp-theme/git-vs-main.sh
```

### To Do:
- [ ] Waiting on a standardized template which will allow more detailed battery iconography
