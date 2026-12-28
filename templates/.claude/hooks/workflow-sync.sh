#!/bin/sh
# Purpose: show a session the workflow changes it has not seen yet.
# Job: read the last seen version from .local/workflow-version, print the newer entries of WORKFLOW_CHANGELOG.md with instructions, store the newest version. Silent when nothing is new.
# If it fails: read the entries of WORKFLOW_CHANGELOG.md above the version in .local/workflow-version, follow their "Read" lines, then write the newest version into that file.
# Prints the entries of WORKFLOW_CHANGELOG.md that this checkout has not seen yet (hook UserPromptSubmit).
# Local files only. No output when nothing is new. Never blocks a prompt: always exits 0.
root="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
log="$root/WORKFLOW_CHANGELOG.md"
seen_file="$root/.local/workflow-version"
[ -f "$log" ] || exit 0

seen="0.0"
[ -f "$seen_file" ] && IFS= read -r seen < "$seen_file"

reader="$root/.claude/scripts/log-since.sh"
[ -f "$reader" ] || exit 0

new="$(sh "$reader" "$log" "$seen")"
[ -n "$new" ] || exit 0

newest="$(sh "$reader" "$log")"
mkdir -p "$root/.local" 2>/dev/null && printf '%s\n' "$newest" 2>/dev/null > "$seen_file"

cat <<TEXT
[workflow sync] The AI workflow of this repository changed (last seen here: $seen, now: $newest). The developer may not know this.
Do this in the same turn, without being asked:
1. The entries below are the change. Open only the files and sections their "Read" lines name, and only the ones this request needs. Do not re-read whole files.
2. Apply "On the next request" of the entries below as far as they fit the request. Items under "Ask first" need a yes; do not hold up the request for them.
3. Tell the developer in one or two lines, in their language, what is new for them. Then do their request.
Do not commit, push, or rewrite existing documents, code or notes because of this sync.

TEXT
printf '%s\n' "$new"
exit 0
