# Shared by the run.sh of each Creating Skill's Benchmark. Source it, call `prepare`, set `prompt`, call `run_session`.
# Needs bwrap, PLAYWRIGHT_DIR (a folder with node_modules/playwright and its browser installed)
# and, for the Baseline, FRONTEND_DESIGN_DIR (the folder of the frontend-design plugin).
# CONTINUE=1 with the same arguments picks up a session that was stopped, for example by a usage limit.
# HIDE names further folders the session must not see, separated by colons, such as the one with your other projects.
repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
model=${MODEL:-opus} effort=${EFFORT:-medium}
fail() { echo "run.sh: $1" >&2; exit 1; }

# prepare <skill|baseline> <new output folder>: checks everything and sets `side`, `out`, `parent` and `tools`.
prepare() {
  side=$1 out=$2
  [[ $side == skill || $side == baseline ]] || fail "first argument must be 'skill' or 'baseline'"
  [[ -n $out ]] || fail "third argument must be a new output folder"
  if [[ -n ${CONTINUE:-} ]]; then
    [[ -d $out/projects ]] || fail "nothing to continue in $out"
  else
    [[ ! -e $out ]] || fail "$out exists already; name a new folder"
  fi
  command -v bwrap >/dev/null || fail "bwrap is missing; install bubblewrap"
  [[ -d ${PLAYWRIGHT_DIR:-}/node_modules/playwright ]] || fail "set PLAYWRIGHT_DIR to a folder with node_modules/playwright"
  local plugin=$repo/plugin
  [[ $side == skill ]] || plugin=${FRONTEND_DESIGN_DIR:-}
  [[ -d $plugin/skills ]] || fail "no plugin at '$plugin'; for the Baseline set FRONTEND_DESIGN_DIR"

  mkdir -p "$out/work" "$out/plugin" "$out/tmp" "$out/projects"
  out=$(cd "$out" && pwd)
  parent=$(dirname "$out")
  [[ $parent != / && $parent != "$HOME" ]] || fail "put $out into a folder of its own, because everything beside it gets hidden"
  [[ -n ${CONTINUE:-} ]] || cp -r "$plugin/." "$out/plugin/"
  tools="Playwright is ready: load it in Node with require('/tmp/playwright/node_modules/playwright'). Nobody can answer questions during this session, so decide yourself where something is open."
}

# baseline_prompt: the Baseline's `prompt` for the Brief in `text`.
baseline_prompt() {
  prompt="Use the frontend-design:frontend-design skill to design what the Brief below describes, as a finished, working prototype that works offline in one HTML file. Save it as design.html in the current folder.

$tools

$text"
}

# run_session: runs `prompt` in $out/work and expects design.html there.
# The session sees neither this repo, other results, installed plugins, earlier sessions nor personal instructions.
run_session() {
  local main d f extra hide=() resume=()
  if [[ -n ${CONTINUE:-} ]]; then
    resume=(--continue)
    prompt="The session was interrupted. Continue where you stopped and finish the task."
  fi
  printf '%s\n' "$prompt" >> "$out/prompt.txt"
  main=$(dirname "$(git -C "$repo" rev-parse --path-format=absolute --git-common-dir)")
  IFS=: read -ra extra <<< "${HIDE:-}"
  for d in "${extra[@]}" "$main" "$repo" "$parent" "$HOME/.claude/plugins" "$HOME/.claude/skills" "$HOME/.claude/commands" "$HOME/.claude/file-history" "$HOME/.claude/plans"; do
    [[ -d $d ]] && hide+=(--tmpfs "$d")
  done
  : > "$out/empty"
  for f in "$HOME/.claude/CLAUDE.md" "$HOME/.claude/design-taste.md"; do
    [[ -f $f ]] && hide+=(--ro-bind "$out/empty" "$f")
  done

  # Without the ceiling of 0, claude -p stops a reviewer in the background 10 minutes after the last turn.
  env -u CLAUDECODE -u CLAUDE_CODE_ENTRYPOINT -u CLAUDE_CODE_SESSION_ID CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS=0 \
  bwrap --ro-bind / / --dev-bind /dev /dev --proc /proc --bind "$HOME/.claude" "$HOME/.claude" --bind "$HOME/.claude.json" "$HOME/.claude.json" \
    "${hide[@]}" --bind "$out/projects" "$HOME/.claude/projects" --bind "$out/tmp" /tmp --bind "$out/work" /tmp/work --ro-bind "$out/plugin" /tmp/plugin \
    --ro-bind "$PLAYWRIGHT_DIR" /tmp/playwright --unshare-pid --die-with-parent --chdir /tmp/work \
    claude -p "${resume[@]}" --model "$model" --effort "$effort" --setting-sources project --strict-mcp-config \
    --plugin-dir /tmp/plugin --permission-mode auto --output-format stream-json --verbose \
    <<< "$prompt" >> "$out/session.jsonl" 2> "$out/errors.txt" || fail "the session failed; see $out/errors.txt and the end of $out/session.jsonl"

  [[ -f $out/work/design.html ]] || fail "the session ended without design.html; see the end of $out/session.jsonl"
  echo "$out/work/design.html"
}
