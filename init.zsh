# Prompt setup for zsh. Source from ~/.zshrc:
#   source /path/to/omp-theme/init.zsh
# Everything resolves relative to this file, so the clone can live anywhere.
_omp_theme_dir=${${(%):-%x}:A:h}
export OMP_THEME_DIR="$_omp_theme_dir"
eval "$(oh-my-posh init zsh --config "$_omp_theme_dir/powerlevel10k.omp.json")"
# Must come after oh-my-posh init, which defines an empty set_poshcontext placeholder
source "$_omp_theme_dir/git-vs-main.sh"
unset _omp_theme_dir
