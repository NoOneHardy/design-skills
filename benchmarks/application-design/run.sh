#!/usr/bin/env bash
# Runs one side of the Benchmark in an isolated session.
#   run.sh <skill|baseline> <inventory|repair-planning|path to a Brief> <new output folder>
# Needs bwrap, PLAYWRIGHT_DIR (a folder with node_modules/playwright and its browser installed)
# and, for the Baseline, FRONTEND_DESIGN_DIR (the folder of the frontend-design plugin).
# HIDE names further folders the session must not see, separated by colons, such as the one with your other projects.
set -euo pipefail
fail() { echo "run.sh: $1" >&2; exit 1; }

side=${1:-} brief=${2:-} out=${3:-}
here=$(cd "$(dirname "$0")" && pwd)
repo=$(cd "$here/../.." && pwd)
model=${MODEL:-opus} effort=${EFFORT:-medium}

[[ $side == skill || $side == baseline ]] || fail "first argument must be 'skill' or 'baseline'"
[[ -n $out ]] || fail "third argument must be a new output folder"
[[ ! -e $out ]] || fail "$out exists already; name a new folder"
command -v bwrap >/dev/null || fail "bwrap is missing; install bubblewrap"
[[ -d ${PLAYWRIGHT_DIR:-}/node_modules/playwright ]] || fail "set PLAYWRIGHT_DIR to a folder with node_modules/playwright"
if [[ $side == skill ]]; then plugin=$repo/plugin; else plugin=${FRONTEND_DESIGN_DIR:-}; fi
[[ -d $plugin/skills ]] || fail "no plugin at '$plugin'; for the Baseline set FRONTEND_DESIGN_DIR"

mkdir -p "$out/work" "$out/plugin"
out=$(cd "$out" && pwd)
parent=$(dirname "$out")
[[ $parent != / && $parent != "$HOME" ]] || fail "put $out into a folder of its own, because everything beside it gets hidden"
cp -r "$plugin/." "$out/plugin/"
case $brief in
  inventory) text=$(cat "$here/../design-review/inventory-basis.md"; echo; cat "$here/briefs/inventory-additions.md") ;;
  repair-planning) text=$(cat "$here/briefs/repair-planning.md"); cp -r "$here/workshop-app/." "$out/work/" ;;
  *) [[ -f $brief ]] || fail "no Brief at '$brief'"; text=$(cat "$brief") ;;
esac

tools="Playwright is ready: load it in Node with require('/tmp/playwright/node_modules/playwright'). Nobody can answer questions during this session, so decide yourself where something is open."
if [[ $side == skill ]]; then
  prompt="Use the design-skills:application-design skill for the Brief below.

$tools There are no Design Wishes. The Brief is fixed: at the stop where the user approves it, have a new general-purpose agent approve it. At the stop where the user chooses, start another one, give it only the Brief and the three files, let it use them in the browser, and have it choose one by uniqueness, usability, contrast, and how clear and appealing it is at first glance. Every DESIGN.md entry you propose counts as approved. At the end, save a copy of the finished Prototype without the switch for its states as design.html in the current folder.

$text"
else
  prompt="Use the frontend-design:frontend-design skill to design what the Brief below describes, as a finished, working prototype that works offline in one HTML file. Save it as design.html in the current folder.

$tools

$text"
fi
printf '%s\n' "$prompt" > "$out/prompt.txt"

# The session sees neither this repo, other results, installed plugins, earlier sessions nor personal instructions.
main=$(dirname "$(git -C "$repo" rev-parse --path-format=absolute --git-common-dir)")
IFS=: read -ra extra <<< "${HIDE:-}"
hide=()
for d in "${extra[@]}" "$main" "$repo" "$parent" "$HOME/.claude/plugins" "$HOME/.claude/projects" "$HOME/.claude/skills" "$HOME/.claude/commands" "$HOME/.claude/file-history" "$HOME/.claude/plans"; do
  [[ -d $d ]] && hide+=(--tmpfs "$d")
done
for f in "$HOME/.claude/CLAUDE.md" "$HOME/.claude/design-taste.md"; do
  [[ -f $f ]] && hide+=(--ro-bind /dev/null "$f")
done

env -u CLAUDECODE -u CLAUDE_CODE_ENTRYPOINT -u CLAUDE_CODE_SESSION_ID \
bwrap --ro-bind / / --dev-bind /dev /dev --proc /proc --bind "$HOME/.claude" "$HOME/.claude" --bind "$HOME/.claude.json" "$HOME/.claude.json" \
  "${hide[@]}" --tmpfs /tmp --bind "$out/work" /tmp/work --ro-bind "$out/plugin" /tmp/plugin \
  --ro-bind "$PLAYWRIGHT_DIR" /tmp/playwright --unshare-pid --die-with-parent --chdir /tmp/work \
  claude -p --model "$model" --effort "$effort" --setting-sources project --strict-mcp-config \
  --plugin-dir /tmp/plugin --permission-mode auto --output-format stream-json --verbose \
  < "$out/prompt.txt" > "$out/session.jsonl" 2> "$out/errors.txt" || fail "the session failed; see $out/errors.txt and the end of $out/session.jsonl"

[[ -f $out/work/design.html ]] || fail "the session ended without design.html; see the end of $out/session.jsonl"
echo "$out/work/design.html"
