# Rules for the skill set

The **skill set** is `.claude/skills/`, `.claude/agents/`, `.claude/hooks/`, `.claude/scripts/`, `.claude/settings.json`, this file, `WORKFLOW.md` and `WORKFLOW_CHANGELOG.md`.
Not part of it: `.claude/settings.local.json` (personal).

## 1. Compatibility: every new or changed skill and script

It must work on Windows (Git Bash), macOS and Linux.

- Shell scripts: `#!/bin/sh`, POSIX only. No bash-only syntax. No GNU-only forms (`grep -P`, `\b`, `\|` in a basic pattern, `sed -i`, `readlink -f`, `date -d`). No tool that is not installed by default, such as `jq`.
- Python: Python 3, standard library only; name any extra package in the skill. Pass `encoding='utf-8'` to every text `open`. Turn `\` into `/` before matching a path from `glob` or `os.path`.
- Paths: relative to the repository root or to the script, with the exact letter case, quoted (folders may hold spaces).
- Line endings are LF (`.gitattributes`).
- Commands written in a skill: `python` or `python3`, whichever the machine has.
- Run it on each system you can before shipping. Report what was not run, for example "not tested on macOS".

## 2. Every script says what it is for

The top of the script (docstring or comment block) has:

```text
Purpose: <one sentence: what the script is for>
Job: <what it reads, what it does, what it writes>
If it fails: <how to get the same result by hand or with a similar script>
```

A session whose script fails reads these lines and does the job another way: by hand, or with a temporary script outside the repository. It says that it did so. It tells the developer.

## 3. Logs

A skill change that alters output adds an entry to that skill's change log. Every change that others must notice adds an entry to `WORKFLOW_CHANGELOG.md`, by the ground rules in `WORKFLOW.md`, "Change logs".
