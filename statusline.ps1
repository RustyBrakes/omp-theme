# PowerShell twin of statusline.sh: Claude Code status line for Windows without bash.
# Renders cc-powerlevel10k.omp.json with oh-my-posh, plus two extras the theme reads from the environment:
#   $env:POSH_GIT_VS_MAIN  branch divergence from origin/main, e.g. "main +3 -12"
#   $env:POSH_5H_LEFT      time until the 5-hour rate limit resets, e.g. "1h42m"
# Requires PowerShell 7+ and oh-my-posh on PATH. Use as Claude Code's statusLine command:
#   pwsh -NoProfile -File C:/path/to/omp-theme/statusline.ps1
[Console]::InputEncoding = [Console]::OutputEncoding = $OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$json = [Console]::In.ReadToEnd()
try { $data = $json | ConvertFrom-Json -DateKind String } catch { $data = $null }

$dir = if ($data.workspace.current_dir) { $data.workspace.current_dir } else { $data.cwd }
if ($dir -and (Test-Path -LiteralPath $dir)) { Set-Location -LiteralPath $dir }

. (Join-Path $PSScriptRoot 'git-vs-main.ps1')
Set-PoshContext

$env:POSH_5H_LEFT = $null
$resets = $data.rate_limits.five_hour.resets_at
if ($null -ne $resets) {
    try {
        $at = if ($resets -is [string]) { [DateTimeOffset]::Parse($resets, [cultureinfo]::InvariantCulture) }
              else { [DateTimeOffset]::FromUnixTimeSeconds([long]$resets) }
        $left = $at - [DateTimeOffset]::UtcNow
        if ($left.TotalSeconds -gt 0) {
            $h = [int][math]::Floor($left.TotalHours)
            $env:POSH_5H_LEFT = if ($h -gt 0) { "${h}h$($left.Minutes)m" } else { "$($left.Minutes)m" }
        }
    } catch { }
}

$json | oh-my-posh claude --config (Join-Path $PSScriptRoot 'cc-powerlevel10k.omp.json')
