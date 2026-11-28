# Prompt setup for PowerShell. Dot-source from your profile:
#   . C:\path\to\omp-theme\init.ps1
# Everything resolves relative to this file, so the clone can live anywhere.
$global:OmpThemeDir = $PSScriptRoot
oh-my-posh init pwsh --config (Join-Path $PSScriptRoot 'powerlevel10k.omp.json') | Invoke-Expression
# Must come after oh-my-posh init, which defines an empty Set-PoshContext placeholder
. (Join-Path $PSScriptRoot 'git-vs-main.ps1')
