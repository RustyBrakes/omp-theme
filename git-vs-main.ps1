# PowerShell twin of git-vs-main.sh.
# Exposes how the current branch has diverged from the remote default branch (origin/main)
# as $env:POSH_GIT_VS_MAIN, e.g. "main +3 -12". Empty outside git or when on the default branch.
# oh-my-posh calls Set-PoshContext before each prompt, so dot-source this *after* oh-my-posh init.
function Set-PoshContext {
    $env:POSH_GIT_VS_MAIN = $null
    $base = git symbolic-ref --short -q refs/remotes/origin/HEAD 2>$null
    if (-not $base) { return }
    $name = $base -replace '^origin/', ''
    if ((git rev-parse --abbrev-ref HEAD 2>$null) -eq $name) { return }
    $counts = git rev-list --left-right --count "$base...HEAD" 2>$null
    if (-not $counts) { return }
    $behind, $ahead = [int[]]($counts -split '\s+')
    $s = ''
    if ($ahead -gt 0) { $s += " +$ahead" }
    if ($behind -gt 0) { $s += " -$behind" }
    $env:POSH_GIT_VS_MAIN = "$name$(if ($s) { $s } else { ' =' })"
}
