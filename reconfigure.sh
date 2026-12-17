#!/sh
set -eu
dir=$(dirname "$(readlink -f "$0")")
GUILE_LOAD_PATH="$dir" exec guix system reconfigure "$dir/config.scm"
