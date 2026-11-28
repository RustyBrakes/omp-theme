# Exposes how the current branch has diverged from the remote default branch (origin/main)
# as $POSH_GIT_VS_MAIN, e.g. "main +3 -12". Empty outside git or when on the default branch.
function set_poshcontext() {
    POSH_GIT_VS_MAIN=""
    local base cur counts
    base=$(git symbolic-ref --short -q refs/remotes/origin/HEAD 2>/dev/null) || { export POSH_GIT_VS_MAIN; return; }
    cur=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
    if [ "$cur" != "${base#origin/}" ] && counts=$(git rev-list --left-right --count "$base...HEAD" 2>/dev/null); then
        local behind=${counts%%[[:space:]]*} ahead=${counts##*[[:space:]]} s=""
        (( ahead > 0 )) && s+=" +$ahead"
        (( behind > 0 )) && s+=" -$behind"
        POSH_GIT_VS_MAIN="${base#origin/}${s:- =}"
    fi
    export POSH_GIT_VS_MAIN
}
