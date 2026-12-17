# omp-theme

Personal oh-my-posh setup: a prompt theme and a Claude Code status line that look the same in PowerShell, WSL, Linux and macOS, on any machine.

## Files

| Files | Status |
|---|---|
| `powerlevel10k.omp.json` | Live prompt theme |
| `cc-powerlevel10k.omp.json` | Live Claude Code status line theme |
| `init.ps1` / `init.sh` / `init.zsh` | Prompt setup, one line in the shell profile |
| `statusline.ps1` / `statusline.sh` | Claude Code `statusLine` wrappers |
| `git-vs-main.ps1` / `git-vs-main.sh` | Set `POSH_GIT_VS_MAIN` for both themes |

The old Chameleon themes were retired in November 2026; the last copies are at the `chameleon-final` tag.

## Setting up a machine

When asked to set this up, work through these steps for each environment present (native Windows and WSL are separate environments with separate config files). Check what is already there before changing anything, and ask before installing software.

1. **oh-my-posh**, new enough to have the `claude` segment (tested on 31.4.0). Check with `oh-my-posh version`.
   - Windows: `winget install JanDeDobbeleer.OhMyPosh --source winget`
   - macOS: `brew install jandedobbeleer/oh-my-posh/oh-my-posh`
   - Linux / WSL: `curl -s https://ohmyposh.dev/install.sh | bash -s`, then make sure the install dir (usually `~/.local/bin`) is on `PATH` before the prompt line in `~/.bashrc`.
2. **Dependencies.** bash status line: `jq`. PowerShell status line: PowerShell 7+ (`pwsh`), not Windows PowerShell 5.1. Both: `git`.
3. **Nerd Font. Always remind the user about this, even if everything else is done.** Both themes use Nerd Font v3 icons; without one they render as empty boxes. Installing a font is not enough: the terminal must be set to use it, and you usually cannot verify that from a script, so ask the user to confirm the icons look right.
   - Install: `oh-my-posh font install` and pick one. The work machine uses Recursive ("RecMonoSmCasual Nerd Font Mono").
   - Windows Terminal: Settings → Profiles → Defaults → Appearance → Font face. WSL uses the Windows terminal's font, so install it on the Windows side.
   - VS Code terminal: `terminal.integrated.fontFamily`.
4. **Prompt.** Add one line to the shell profile, pointing at this clone. Replace any existing `oh-my-posh init` line rather than adding a second one.
   - PowerShell (`$PROFILE`): `. C:\path\to\repo\init.ps1`
   - bash (`~/.bashrc`): `source /path/to/repo/init.sh`
   - zsh (`~/.zshrc`, the macOS default): `source /path/to/repo/init.zsh`. If Powerlevel10k (the zsh theme) is set up, remove its instant-prompt block and `source .../powerlevel10k.zsh-theme` / `~/.p10k.zsh` lines too, or the two prompts fight.
5. **Claude Code status line.** Merge this key into `~/.claude/settings.json`; never overwrite the rest of the file.
   - Windows: `"statusLine": { "type": "command", "command": "pwsh -NoProfile -File C:/path/to/repo/statusline.ps1", "padding": 0 }`
   - bash, zsh and macOS: `"statusLine": { "type": "command", "command": "bash /path/to/repo/statusline.sh", "padding": 0 }`. On macOS the system bash (3.2) and `/usr/bin/jq` are enough.
6. **Verify**, then tell the user to open a new shell and restart Claude Code.
   - Prompt: start a fresh shell and check `POSH_CONFIG` (PowerShell: `$env:POSH_CONFIG`) points at `powerlevel10k.omp.json`.
   - Status line: pipe sample input through the wrapper and check it prints a line with three bars, the middle one containing `93` followed by a minutes countdown such as `45m`.

     ```bash
     echo '{"workspace":{"current_dir":"'"$PWD"'"},"model":{"display_name":"Claude Fable 5.2"},"rate_limits":{"five_hour":{"used_percentage":93,"resets_at":'$(( $(date +%s) + 2700 ))'}}}' | bash statusline.sh
     ```

On Windows with WSL, use one clone on the Windows side for both (WSL reaches it under `/mnt/c/...`).

## Known gaps

- **The PowerShell status line is slow**, about 0.7s per refresh against 0.1s for calling `oh-my-posh claude` directly, because of PowerShell start-up. The README has the direct command as a fallback.

## Changing things

- The `.ps1`, `.sh` and `.zsh` files are twins. Change them together, and keep behaviour identical. `init.zsh` reuses `git-vs-main.sh`, so keep that file valid in both bash and zsh.
- The two live themes share a palette and the git segment template. Keep them in step.
- `.sh` and `.zsh` files must stay LF (`.gitattributes` enforces it). Theme files are JSON with comments.
- `resets_at` in the status line input is a Unix epoch number. oh-my-posh drops its `claude` segments if it is a string.
- Test before committing: render the prompt in a fresh shell, and run the status line sample above through both wrappers.
- This is a public repo. Keep machine names, work details and personal paths out of it. Commits use the personal email set in this clone's git config.
