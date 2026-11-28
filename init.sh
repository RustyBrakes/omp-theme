# Prompt setup for bash. Source from ~/.bashrc:
#   source /path/to/omp-theme/init.sh
# Everything resolves relative to this file, so the clone can live anywhere.
_omp_theme_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
export OMP_THEME_DIR="$_omp_theme_dir"
eval "$(oh-my-posh init bash --config "$_omp_theme_dir/powerlevel10k.omp.json")"
# Must come after oh-my-posh init, which defines an empty set_poshcontext placeholder
source "$_omp_theme_dir/git-vs-main.sh"
unset _omp_theme_dir
