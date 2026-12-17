# PowerShell twin of statusline.sh: Claude Code status line for Windows without bash.
# Renders cc-powerlevel10k.omp.json with oh-my-posh, plus one extra the theme reads from the environment:
#   $env:POSH_GIT_VS_MAIN  branch divergence from origin/main, e.g. "main +3 -12"
# Requires PowerShell 7+ and oh-my-posh on PATH. Use as Claude Code's statusLine command:
#   pwsh -NoProfile -File C:/path/to/omp-theme/statusline.ps1
[Console]::InputEncoding = [Console]::OutputEncoding = $OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$json = [Console]::In.ReadToEnd()
try { $data = $json | ConvertFrom-Json -DateKind String } catch { $data = $null }

$dir = if ($data.workspace.current_dir) { $data.workspace.current_dir } else { $data.cwd }
if ($dir -and (Test-Path -LiteralPath $dir)) { Set-Location -LiteralPath $dir }

. (Join-Path $PSScriptRoot 'git-vs-main.ps1')
Set-PoshContext

$json | oh-my-posh claude --config (Join-Path $PSScriptRoot 'cc-powerlevel10k.omp.json')
