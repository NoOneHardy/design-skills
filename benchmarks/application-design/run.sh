#!/usr/bin/env bash
# Runs one side of the Benchmark in an isolated session. ../session.sh says what it needs.
#   run.sh <skill|baseline> <inventory|repair-planning|path to a Brief> <new output folder>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
source "$here/../session.sh"
brief=${2:-}
case $brief in
  inventory) text=$(cat "$here/../design-review/inventory-basis.md"; echo; cat "$here/briefs/inventory-additions.md") ;;
  repair-planning) text=$(cat "$here/briefs/repair-planning.md") ;;
  *) [[ -f $brief ]] || fail "no Brief at '$brief'"; text=$(cat "$brief") ;;
esac
prepare "${1:-}" "${3:-}"
[[ $brief != repair-planning ]] || cp -r "$here/workshop-app/." "$out/work/"

if [[ $side == skill ]]; then
  prompt="Use the design-skills:application-design skill for the Brief below.

$tools There are no Design Wishes. The Brief is fixed: at the stop where the user approves it, have a new general-purpose agent approve it. At the stop where the user chooses, start another one, give it only the Brief and the three files, let it use them in the browser, and have it choose one by uniqueness, usability, contrast, and how clear and appealing it is at first glance. Every DESIGN.md entry you propose counts as approved. At the end, save a copy of the finished Prototype without the switch for its states as design.html in the current folder.

$text"
else
  prompt="Use the frontend-design:frontend-design skill to design what the Brief below describes, as a finished, working prototype that works offline in one HTML file. Save it as design.html in the current folder.

$tools

$text"
fi
run_session
