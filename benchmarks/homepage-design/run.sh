#!/usr/bin/env bash
# Runs one side of the Benchmark in an isolated session. ../session.sh says what it needs.
#   run.sh <skill|baseline> <listening-tunnel|boat-course|path to a Brief> <new output folder>
# A Brief given by path is a Markdown file, or a folder with brief.md and a folder material/, whose content both sides receive.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
source "$here/../session.sh"
brief=${2:-}
[[ -n $brief ]] || fail "second argument must be a Brief"
[[ ! -d $here/briefs/$brief ]] || brief=$here/briefs/$brief
material=
if [[ -d $brief ]]; then material=$brief/material brief=$brief/brief.md; fi
[[ -f $brief ]] || fail "no Brief at '$brief'"
text=$(cat "$brief")
prepare "${1:-}" "${3:-}"
if [[ -d $material ]]; then cp -r "$material/." "$out/work/"; fi

tools="$tools No image generator is available. Images in the folder images/, if there are any, belong to the user, who wants their \"AI-generated\" label to stay visible."
if [[ $side == skill ]]; then
  prompt="Use the design-skills:homepage-design skill for the Brief below.

$tools There are no Design Wishes and no references. The Brief and its wording are fixed: at the stop where the user approves it, have a new general-purpose agent approve it. At each stop where the user chooses, start another new one, give it only the Brief and the three files, let it use them in the browser on a phone and a desktop width, and have it choose one by clarity, memorability, beauty and first impression. Every DESIGN.md entry you propose counts as approved. At the end, save a copy of the finished Prototype as design.html in the current folder, without its switch and with the \"Sample\" tags hidden.

$text"
else
  prompt="Use the frontend-design:frontend-design skill to design what the Brief below describes, as a finished, working prototype that works offline in one HTML file. Save it as design.html in the current folder.

$tools

$text"
fi
run_session
