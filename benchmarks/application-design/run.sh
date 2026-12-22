#!/usr/bin/env bash
# Runs one side of the Benchmark in an isolated session.
#   run.sh <skill|baseline> <inventory|repair-planning|path to a Brief> <new output folder>
# Needs bwrap, PLAYWRIGHT_DIR (a folder with node_modules/playwright and its browser installed)
# and, for the Baseline, FRONTEND_DESIGN_DIR (the folder of the frontend-design plugin).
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
cp -r "$plugin/." "$out/plugin/"
case $brief in
  inventory) text=$(cat "$here/../design-review/inventory-basis.md"; echo; cat "$here/briefs/inventory-additions.md") ;;
  repair-planning) text=$(cat "$here/briefs/repair-planning.md"); cp -r "$here/workshop-app/." "$out/work/" ;;
  *) [[ -f $brief ]] || fail "no Brief at '$brief'"; text=$(cat "$brief") ;;
esac

tools="Playwright is ready: load it in Node with require('/tmp/playwright/node_modules/playwright'). Nobody can answer questions during this session, so decide yourself where something is open."
if [[ $side == skill ]]; then
  prompt="Use the design-skills:application-design skill for the Brief below.

$tools The Brief is approved as it stands and there are no Design Wishes. At the stop where the user chooses, start a new general-purpose agent, give it only the Brief and the three files, let it use them in the browser, and have it choose one by uniqueness, usability and contrast. Every DESIGN.md entry you propose counts as approved. At the end, save a copy of the finished Prototype without the switch for its states as design.html in the current folder.

$text"
else
  prompt="Use the frontend-design:frontend-design skill to design what the Brief below describes, as a finished, working prototype that works offline in one HTML file. Save it as design.html in the current folder.

$tools

$text"
fi
printf '%s\n' "$prompt" > "$out/prompt.txt"

# The session sees no other project, no installed plugin, no earlier session and no personal instructions.
hide=()
for d in "$HOME/coding" "$HOME/.claude/plugins" "$HOME/.claude/projects" "$HOME/.claude/skills" "$HOME/.claude/commands" "$HOME/.claude/file-history" "$HOME/.claude/plans"; do
  [[ -d $d ]] && hide+=(--tmpfs "$d")
done
[[ -f $HOME/.claude/CLAUDE.md ]] && hide+=(--ro-bind /dev/null "$HOME/.claude/CLAUDE.md")

env -u CLAUDECODE -u CLAUDE_CODE_ENTRYPOINT -u CLAUDE_CODE_SESSION_ID \
bwrap --ro-bind / / --dev-bind /dev /dev --proc /proc --bind "$HOME/.claude" "$HOME/.claude" --bind "$HOME/.claude.json" "$HOME/.claude.json" \
  "${hide[@]}" --tmpfs /tmp --bind "$out/work" /tmp/work --ro-bind "$out/plugin" /tmp/plugin \
  --ro-bind "$PLAYWRIGHT_DIR" /tmp/playwright --unshare-pid --die-with-parent --chdir /tmp/work \
  claude -p --model "$model" --effort "$effort" --setting-sources project --strict-mcp-config \
  --plugin-dir /tmp/plugin --permission-mode auto --output-format stream-json --verbose \
  < "$out/prompt.txt" > "$out/session.jsonl" 2> "$out/errors.txt" || fail "the session failed; see $out/errors.txt and the end of $out/session.jsonl"

[[ -f $out/work/design.html ]] || fail "the session ended without design.html; see the end of $out/session.jsonl"
echo "$out/work/design.html"
