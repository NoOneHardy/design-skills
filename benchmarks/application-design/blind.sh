#!/usr/bin/env bash
# Copies finished designs under neutral names in random order and prints nothing that tells them apart.
#   blind.sh <new folder> <key file outside it> <design.html> <design.html> [...]
set -euo pipefail
[[ $# -ge 4 ]] || { echo "usage: blind.sh <new folder> <key file> <design> <design> [...]" >&2; exit 1; }
dir=$1 key=$2; shift 2
[[ ! -e $dir && ! -e $key ]] || { echo "blind.sh: '$dir' or '$key' exists already; name new ones" >&2; exit 1; }
for f in "$@"; do [[ -f $f ]] || { echo "blind.sh: no file '$f'" >&2; exit 1; }; done
mkdir -p "$dir"
case $(realpath -m "$key") in "$(realpath "$dir")"/*) rmdir "$dir"; echo "blind.sh: put the key file outside '$dir', or it gives the answer away" >&2; exit 1 ;; esac
n=0
printf '%s\n' "$@" | shuf | while IFS= read -r f; do
  n=$((n + 1)); cp "$f" "$dir/$n.html"; echo "$n = $f" >> "$key"
done
touch -d '2000-01-01' "$dir"/*.html
echo "Compare the files in $dir. The key is in $key."
